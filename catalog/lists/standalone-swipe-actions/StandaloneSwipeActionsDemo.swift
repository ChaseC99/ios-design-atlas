import SwiftUI

@available(iOS 27.0, *)
struct StandaloneSwipeActionsDemo: View {
    @State private var archived = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Inbox").font(.largeTitle.bold())
            if archived {
                Label("Note archived", systemImage: "archivebox.fill")
                Button("Restore card") { archived = false }
            } else {
                VStack {
                    Label("Field notes", systemImage: "note.text")
                        .font(.headline)
                        .padding(24)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.teal.opacity(0.12), in: .rect(cornerRadius: 16))
                        .accessibilityIdentifier("capture-open")
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button("Archive", systemImage: "archivebox") { archived = true }
                                .tint(.orange)
                        }
                }
                .swipeActionsContainer()
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

#Preview { if #available(iOS 27.0, *) { StandaloneSwipeActionsDemo() } }
