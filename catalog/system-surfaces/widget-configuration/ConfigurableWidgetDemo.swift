import SwiftUI
import WidgetKit
import AppIntents

#if ATLAS_WIDGET_EXTENSION
nonisolated enum AtlasWidgetDestination: String, AppEnum {
    case harbor, forest, mountains
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Destination"
    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .harbor: "Harbor", .forest: "Forest", .mountains: "Mountains"
    ]
    var title: String { rawValue.capitalized }
    var symbol: String {
        switch self { case .harbor: "sailboat.fill"; case .forest: "tree.fill"; case .mountains: "mountain.2.fill" }
    }
}
struct AtlasDestinationConfiguration: WidgetConfigurationIntent {
    static let title: LocalizedStringResource = "Choose a destination"
    static let description = IntentDescription("Personalize a local sample widget.")
    @Parameter(title: "Destination", default: .harbor) var destination: AtlasWidgetDestination
    @Parameter(title: "Show caption", default: true) var showCaption: Bool
}
struct AtlasDestinationEntry: TimelineEntry {
    let date: Date
    let destination: AtlasWidgetDestination
    let showCaption: Bool
}
struct AtlasDestinationProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> AtlasDestinationEntry {
        AtlasDestinationEntry(date: .now, destination: .harbor, showCaption: true)
    }
    func snapshot(for configuration: AtlasDestinationConfiguration, in context: Context) async -> AtlasDestinationEntry {
        AtlasDestinationEntry(date: .now, destination: configuration.destination, showCaption: configuration.showCaption)
    }
    func timeline(for configuration: AtlasDestinationConfiguration, in context: Context) async -> Timeline<AtlasDestinationEntry> {
        Timeline(entries: [await snapshot(for: configuration, in: context)], policy: .never)
    }
}
struct AtlasDestinationWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: "AtlasDestinationWidget", intent: AtlasDestinationConfiguration.self, provider: AtlasDestinationProvider()) { entry in
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: entry.destination.symbol).font(.largeTitle).foregroundStyle(.teal).widgetAccentable()
                Spacer(minLength: 0)
                Text(entry.destination.title).font(.title2.bold())
                if entry.showCaption { Text("A place to pause.").font(.caption).foregroundStyle(.secondary) }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            .containerBackground(.background, for: .widget)
        }
        .configurationDisplayName("A place to pause")
        .description("Choose a destination and caption in Edit Widget.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
#else
struct ConfigurableWidgetDemo: View {
    @State private var destination = "Harbor"
    @State private var showCaption = true
    private let symbols = ["Harbor": "sailboat.fill", "Forest": "tree.fill", "Mountains": "mountain.2.fill"]
    var body: some View {
        Form {
            Section("Content preview") {
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: symbols[destination] ?? "sailboat.fill").font(.largeTitle).foregroundStyle(.teal)
                    Text(destination).font(.title2.bold())
                    if showCaption { Text("A place to pause.").foregroundStyle(.secondary) }
                }.padding(.vertical, 20)
            }
            Section {
                Picker("Destination", selection: $destination) {
                    ForEach(["Harbor", "Forest", "Mountains"], id: \.self) { Text($0) }
                }
                Toggle("Show caption", isOn: $showCaption)
            } header: { Text("Preview options") } footer: {
                Text("Add A place to pause from Atlas in the Home Screen widget gallery. Touch and hold the installed widget and choose Edit Widget for the real configuration sheet. Each widget keeps its own configuration.")
            }
        }.navigationTitle("Widget configuration")
    }
}
#Preview { NavigationStack { ConfigurableWidgetDemo() } }
#endif
