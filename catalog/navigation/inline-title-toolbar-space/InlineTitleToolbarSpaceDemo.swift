import SwiftUI

struct InlineTitleToolbarSpaceDemo: View {
    @State private var showAdd = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == "three"
    @State private var lastAction: String?

    var body: some View {
        List {
            Toggle("Show Add button", isOn: $showAdd)
            if let lastAction { Text(lastAction) }
        }
        .navigationTitle("Notebook")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button("Search", systemImage: "magnifyingglass") { lastAction = "Search selected" }
                Button("Share", systemImage: "square.and.arrow.up") { lastAction = "Share selected" }
                if showAdd {
                    Button("Add", systemImage: "plus") { lastAction = "Add selected" }
                }
            }
        }
        .accessibilityIdentifier("capture-ready")
    }
}

#Preview { NavigationStack { InlineTitleToolbarSpaceDemo() } }
