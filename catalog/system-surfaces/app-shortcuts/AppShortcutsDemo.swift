import SwiftUI
import AppIntents

nonisolated enum AtlasReadingMood: String, AppEnum {
    case quiet, curious, outdoors
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Mood"
    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .quiet: "Quiet", .curious: "Curious", .outdoors: "Outdoors"
    ]
    var suggestion: String {
        switch self {
        case .quiet: "Find a comfortable chair and read one short chapter."
        case .curious: "Choose a subject you know little about and read its introduction."
        case .outdoors: "Bring a short story to a nearby bench and read for ten minutes."
        }
    }
}
struct AtlasReadingBreakIntent: AppIntent {
    static let title: LocalizedStringResource = "Suggest a reading break"
    static let description = IntentDescription("Return a small local reading suggestion for a chosen mood.")
    @Parameter(title: "Mood", default: .quiet) var mood: AtlasReadingMood
    static var parameterSummary: some ParameterSummary { Summary("Suggest a \(\.$mood) reading break") }
    func perform() async throws -> some IntentResult & ReturnsValue<String> & ProvidesDialog {
        let suggestion = mood.suggestion
        return .result(value: suggestion, dialog: IntentDialog(stringLiteral: suggestion))
    }
}
struct AtlasReadingShortcuts: AppShortcutsProvider {
    static var shortcutTileColor: ShortcutTileColor { .teal }
    static var appShortcuts: [AppShortcut] {
        AppShortcut(intent: AtlasReadingBreakIntent(), phrases: [
            "Suggest a reading break with \(.applicationName)",
            "Find a reading moment in \(.applicationName)"
        ], shortTitle: "Reading break", systemImageName: "book.closed")
    }
}
struct AppShortcutsDemo: View {
    var body: some View {
        Form {
            Section {
                Label("A small reading break", systemImage: "book.closed.fill").font(.title2.bold()).foregroundStyle(.teal)
                Text("The app exposes a native action with a Mood parameter. Its result is text that can feed another action in a shortcut.")
            }
            Section("Find the system action") {
                ShortcutsLink()
                SiriTipView(intent: AtlasReadingBreakIntent())
            }
            Section("Example result · Quiet") {
                Text(AtlasReadingMood.quiet.suggestion)
            }
        }.navigationTitle("App Shortcuts").accessibilityIdentifier("capture-ready")
    }
}
#Preview { NavigationStack { AppShortcutsDemo() } }
