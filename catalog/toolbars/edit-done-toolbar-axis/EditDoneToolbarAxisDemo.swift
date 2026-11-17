import SwiftUI

@available(iOS 27.1, *)
struct EditDoneToolbarAxisDemo: View {
    @State private var editing = false
    @State private var horizontal = ProcessInfo.processInfo.environment["ATLAS_VARIANT"]?.hasPrefix("horizontal") == true

    var body: some View {
        Form {
            Toggle("Keep action horizontal", isOn: $horizontal)
            LabeledContent("Mode") { Text(editing ? "Editing" : "Reading") }
        }
        .navigationTitle("Notebook")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if editing {
                    Button("Done", systemImage: "checkmark") { editing = false }
                } else {
                    Button("Edit") { editing = true }
                }
            }
            .axisBehavior(horizontal ? .horizontalOnly : .automatic)
        }
        .accessibilityIdentifier("capture-ready")
    }
}

#Preview { if #available(iOS 27.1, *) { NavigationStack { EditDoneToolbarAxisDemo() } } }
