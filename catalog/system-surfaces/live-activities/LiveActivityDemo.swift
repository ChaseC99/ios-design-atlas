import SwiftUI
import ActivityKit
import WidgetKit

nonisolated struct AtlasJourneyAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var stopsRemaining: Int
        var arrival: String
        var arrived: Bool
    }
    let destination: String
    let route: String
}

struct AtlasJourneyActivityContent: View {
    let destination: String
    let route: String
    let state: AtlasJourneyAttributes.ContentState
    let isStale: Bool
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: state.arrived ? "checkmark.circle.fill" : "tram.fill")
                .font(.title).foregroundStyle(.teal)
            VStack(alignment: .leading, spacing: 4) {
                Text(state.arrived ? "You've arrived" : destination).font(.headline)
                Text(state.arrived ? route : isStale ? "Waiting for an update" : "\(route) · \(state.stopsRemaining) stops remaining")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 8)
            VStack(alignment: .trailing, spacing: 4) {
                Text(state.arrived ? "Welcome" : state.arrival).font(.title3.bold()).monospacedDigit()
                Text(state.arrived ? destination : "arrival").font(.caption2).foregroundStyle(.secondary)
            }
        }.padding(18)
    }
}

#if ATLAS_WIDGET_EXTENSION
struct AtlasJourneyLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: AtlasJourneyAttributes.self) { context in
            AtlasJourneyActivityContent(destination: context.attributes.destination, route: context.attributes.route,
                                        state: context.state, isStale: context.isStale)
                .activityBackgroundTint(Color(.systemBackground))
                .activitySystemActionForegroundColor(.teal)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Label(context.attributes.route, systemImage: "tram.fill").foregroundStyle(.teal)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text(context.state.arrival).monospacedDigit()
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(context.attributes.destination).font(.headline)
                        Text(context.isStale ? "Waiting for an update" : "\(context.state.stopsRemaining) stops remaining")
                            .font(.caption).foregroundStyle(.secondary)
                        ProgressView(value: Double(5 - context.state.stopsRemaining), total: 5).tint(.teal)
                    }
                }
            } compactLeading: {
                Image(systemName: "tram.fill").foregroundStyle(.teal)
            } compactTrailing: {
                Text("\(context.state.stopsRemaining)").monospacedDigit().foregroundStyle(.teal)
            } minimal: {
                Image(systemName: "tram.fill").foregroundStyle(.teal)
            }
            .keylineTint(.teal)
        }
    }
}
#else
struct LiveActivityDemo: View {
    @State private var activity: Activity<AtlasJourneyAttributes>?
    @State private var status = "No activity started"
    @State private var busy = false
    private let sample = AtlasJourneyAttributes.ContentState(stopsRemaining: 3, arrival: "10:24", arrived: false)
    var body: some View {
        Form {
            Section("Content preview") {
                AtlasJourneyActivityContent(destination: "Harbor Station", route: "Coast line", state: sample, isStale: false)
                    .listRowInsets(EdgeInsets())
            }
            Section {
                Button("Start journey") { start() }.disabled(activity != nil || busy)
                Button("One stop remaining") { update(stale: false) }.disabled(activity == nil || busy)
                Button("Mark information stale") { update(stale: true) }.disabled(activity == nil || busy)
                Button("Arrive and end") { finish(immediately: false) }.disabled(activity == nil || busy)
                Button("Remove sample activity", role: .destructive) { finish(immediately: true) }.disabled(busy)
                Text(status).font(.caption).foregroundStyle(.secondary).accessibilityIdentifier("activity-status")
            } header: { Text("Live Activity") } footer: {
                Text("Start this fictional journey, then return Home or lock the test device. Touch and hold the Dynamic Island to expand it. No location or transit service is used.")
            }
        }
        .navigationTitle("Live Activities")
        .onAppear {
            activity = Activity<AtlasJourneyAttributes>.activities.first { $0.activityState == .active || $0.activityState == .stale }
            if activity != nil { status = "Existing sample activity" }
        }
    }
    private func start() {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { status = "Live Activities are disabled for this app."; return }
        do {
            activity = try Activity.request(attributes: AtlasJourneyAttributes(destination: "Harbor Station", route: "Coast line"),
                                            content: ActivityContent(state: sample, staleDate: .now.addingTimeInterval(15 * 60)), pushType: nil)
            status = "Journey started · 3 stops remaining"
        } catch { status = "Could not start: \(error.localizedDescription)" }
    }
    private func update(stale: Bool) {
        guard let activity else { return }
        busy = true
        Task {
            let next = AtlasJourneyAttributes.ContentState(stopsRemaining: 1, arrival: "10:24", arrived: false)
            await activity.update(ActivityContent(state: next, staleDate: stale ? .now.addingTimeInterval(-1) : .now.addingTimeInterval(15 * 60)))
            status = stale ? "Information marked stale" : "Journey updated · 1 stop remaining"
            busy = false
        }
    }
    private func finish(immediately: Bool) {
        busy = true
        Task {
            let final = AtlasJourneyAttributes.ContentState(stopsRemaining: 0, arrival: "10:24", arrived: true)
            for item in Activity<AtlasJourneyAttributes>.activities {
                await item.end(ActivityContent(state: final, staleDate: nil), dismissalPolicy: immediately ? .immediate : .default)
            }
            activity = nil
            status = immediately ? "Sample activities removed" : "Journey ended · final state remains on the Lock Screen"
            busy = false
        }
    }
}
#Preview { NavigationStack { LiveActivityDemo() } }
#endif
