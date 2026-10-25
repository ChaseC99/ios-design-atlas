import SwiftUI
import UIKit
import UserNotifications
import Combine

@MainActor
final class AtlasNotificationSample: NSObject, ObservableObject, UNUserNotificationCenterDelegate {
    static let shared = AtlasNotificationSample()
    @Published var status = "No sample scheduled."
    @Published var lastAction = "None yet"
    private let center = UNUserNotificationCenter.current()
    private static let requestID = "atlas.local-notification.sample"
    override private init() {
        super.init()
        center.delegate = self
        center.setNotificationCategories([
            UNNotificationCategory(identifier: "ATLAS_READING", actions: [
                UNNotificationAction(identifier: "ATLAS_READ", title: "Mark as read", options: []),
                UNNotificationAction(identifier: "ATLAS_LATER", title: "Remind me later", options: [])
            ], intentIdentifiers: [])
        ])
    }
    func schedule(includeArtwork: Bool, delay: TimeInterval = 5) async {
        do {
            guard try await center.requestAuthorization(options: [.alert, .sound]) else {
                status = "Notifications are disabled. Enable them in Settings to try this sample."
                return
            }
            let content = UNMutableNotificationContent()
            content.title = "A moment to read"
            content.subtitle = "The Harbor Journal"
            content.body = "Your saved story, A quieter day, is ready when you are."
            content.categoryIdentifier = "ATLAS_READING"
            content.threadIdentifier = "atlas-reading"
            if includeArtwork { content.attachments = [try makeArtwork()] }
            // Keep attachment files alive until the notification center has ingested them.
            defer { for attachment in content.attachments { try? FileManager.default.removeItem(at: attachment.url) } }
            try await center.add(UNNotificationRequest(identifier: Self.requestID, content: content,
                trigger: UNTimeIntervalNotificationTrigger(timeInterval: delay, repeats: false)))
            status = "Sample scheduled in \(Int(delay)) seconds. Open the Home Screen or Lock Screen to see it."
        } catch { status = error.localizedDescription }
    }
    func clear() {
        center.removePendingNotificationRequests(withIdentifiers: [Self.requestID])
        center.removeDeliveredNotifications(withIdentifiers: [Self.requestID])
        status = "Sample removed."
    }
    private func makeArtwork() throws -> UNNotificationAttachment {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("atlas-notification-\(UUID().uuidString).png")
        let image = UIGraphicsImageRenderer(size: CGSize(width: 900, height: 500)).image { context in
            UIColor(red: 0.05, green: 0.28, blue: 0.30, alpha: 1).setFill()
            context.fill(CGRect(x: 0, y: 0, width: 900, height: 500))
            UIColor(red: 0.92, green: 0.77, blue: 0.46, alpha: 1).setFill()
            context.cgContext.fillEllipse(in: CGRect(x: 630, y: 60, width: 130, height: 130))
            UIColor(red: 0.13, green: 0.50, blue: 0.49, alpha: 1).setFill()
            context.cgContext.fillEllipse(in: CGRect(x: -120, y: 270, width: 1100, height: 480))
            let symbol = UIImage(systemName: "sailboat.fill", withConfiguration: UIImage.SymbolConfiguration(pointSize: 180))?
                .withTintColor(.white, renderingMode: .alwaysOriginal)
            symbol?.draw(in: CGRect(x: 330, y: 150, width: 240, height: 220))
        }
        guard let data = image.pngData() else { throw CocoaError(.fileWriteUnknown) }
        try data.write(to: url, options: .atomic)
        do { return try UNNotificationAttachment(identifier: "harbor", url: url) }
        catch { try? FileManager.default.removeItem(at: url); throw error }
    }
    nonisolated func userNotificationCenter(_ center: UNUserNotificationCenter,
        willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        [.banner, .list]
    }
    nonisolated func userNotificationCenter(_ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse) async {
        let action = response.actionIdentifier
        await handle(action)
    }
    private func handle(_ action: String) async {
        switch action {
        case "ATLAS_READ": lastAction = "Marked as read"; clear()
        case "ATLAS_LATER": lastAction = "Reminder requested"; await schedule(includeArtwork: false, delay: 60)
        case UNNotificationDefaultActionIdentifier: lastAction = "Opened notification"
        default: break
        }
    }
}

struct LocalNotificationsDemo: View {
    @ObservedObject private var sample = AtlasNotificationSample.shared
    @State private var artwork = true
    var body: some View {
        Form {
            Section("A local reading reminder") {
                Label("The Harbor Journal", systemImage: "sailboat.fill").foregroundStyle(.teal)
                Text("A moment to read").font(.title2.bold())
                Text("Your saved story, A quieter day, is ready when you are.")
                Toggle("Include illustrated attachment", isOn: $artwork)
            }
            Section {
                Button("Schedule sample in 5 seconds") { Task { await sample.schedule(includeArtwork: artwork) } }
                Button("Remove sample", role: .destructive) { sample.clear() }
            } footer: {
                Text("Touch and hold the delivered notification to expand its artwork and actions. This sample schedules one local notification on this device.")
            }
            Section("Status") {
                Text(sample.status)
                LabeledContent("Last action", value: sample.lastAction)
            }
        }.navigationTitle("Notifications").accessibilityIdentifier("capture-ready")
    }
}
#Preview { NavigationStack { LocalNotificationsDemo() } }
