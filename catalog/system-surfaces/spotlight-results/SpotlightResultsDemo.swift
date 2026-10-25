import SwiftUI
import CoreSpotlight
import UniformTypeIdentifiers

struct AtlasSpotlightStory: Identifiable {
    let id: String
    let title: String
    let summary: String
    static let samples = [
        Self(id: "atlas.story.harbor", title: "Harbor mornings", summary: "A short reading sample about the waterfront before the city wakes."),
        Self(id: "atlas.story.forest", title: "A path through the forest", summary: "A local reading sample about slowing down beneath the trees."),
        Self(id: "atlas.story.mountains", title: "Above the clouds", summary: "A local reading sample about a clear morning in the mountains.")
    ]
}
struct SpotlightResultsDemo: View {
    @State private var status = "These samples have not been indexed by this screen."
    @State private var isIndexing = false
    @AppStorage("atlas.spotlight.selected") private var selectedID = ""
    private var selection: AtlasSpotlightStory? { AtlasSpotlightStory.samples.first { $0.id == selectedID } }
    var body: some View {
        List {
            if let selection {
                Section("Opened from Spotlight") {
                    Text(selection.title).font(.title2.bold())
                    Text(selection.summary)
                    Button("Clear selection") { selectedID = "" }
                }
            }
            Section("Local stories") {
                ForEach(AtlasSpotlightStory.samples) { story in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(story.title).font(.headline)
                        Text(story.summary).font(.subheadline).foregroundStyle(.secondary)
                    }.padding(.vertical, 4)
                }
            }
            Section {
                Button("Add samples to Spotlight") { Task { await indexSamples() } }.disabled(isIndexing)
                Button("Remove sample index", role: .destructive) { Task { await removeSamples() } }.disabled(isIndexing)
            } footer: {
                Text("After indexing, open system search and look for Harbor mornings. Search availability and ranking are controlled by the system.")
            }
            Section("Status") { Text(status) }
        }.navigationTitle("Spotlight results").accessibilityIdentifier("capture-ready")
    }
    private func indexSamples() async {
        guard CSSearchableIndex.isIndexingAvailable() else { status = "Spotlight indexing is unavailable on this device."; return }
        isIndexing = true
        status = "Adding sample stories to the system index…"
        defer { isIndexing = false }
        let items = AtlasSpotlightStory.samples.map { story in
            let attributes = CSSearchableItemAttributeSet(contentType: .text)
            attributes.title = story.title
            attributes.displayName = story.title
            attributes.contentDescription = story.summary
            attributes.keywords = ["Atlas", "reading", "story"]
            let item = CSSearchableItem(uniqueIdentifier: story.id, domainIdentifier: "atlas.sample.stories", attributeSet: attributes)
            item.expirationDate = .distantFuture
            return item
        }
        do { try await CSSearchableIndex.default().indexSearchableItems(items); status = "Three local stories indexed. Search for Harbor mornings." }
        catch { status = error.localizedDescription }
    }
    private func removeSamples() async {
        isIndexing = true
        status = "Removing sample stories…"
        defer { isIndexing = false }
        do {
            try await CSSearchableIndex.default().deleteSearchableItems(withDomainIdentifiers: ["atlas.sample.stories"])
            selectedID = ""
            status = "Sample stories removed from the index."
        } catch { status = error.localizedDescription }
    }
    // Call this from the app's onContinueUserActivity(CSSearchableItemActionType) handler,
    // then navigate to this example when it returns true.
    @MainActor static func handle(_ activity: NSUserActivity) -> Bool {
        guard let id = activity.userInfo?[CSSearchableItemActivityIdentifier] as? String,
              AtlasSpotlightStory.samples.contains(where: { $0.id == id }) else { return false }
        UserDefaults.standard.set(id, forKey: "atlas.spotlight.selected")
        return true
    }
}
#Preview { NavigationStack { SpotlightResultsDemo() } }
