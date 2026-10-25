import SwiftUI

struct TextEditorSelectionDemo: View {
    @State private var text = "A little room to wander\n\nThere is something good about a day without a strict plan. Take the longer route, notice a familiar place, and leave time for an unexpected conversation.\n\nKeep a few words here for later."
    @State private var selection: TextSelection?
    @FocusState private var focused: Bool
    private let isCapturing = ProcessInfo.processInfo.arguments.contains("--capture")
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("FIELD NOTES").fontWeight(.semibold)
                Spacer()
                Text("\(text.split(whereSeparator: \.isWhitespace).count) words")
            }.font(.caption).foregroundStyle(.secondary).padding(.horizontal, 24)
            TextEditor(text: $text, selection: $selection)
                .font(.body).scrollContentBackground(.hidden).contentMargins(.horizontal, 18)
                .focused($focused).accessibilityIdentifier("capture-focus")
            if !focused {
                Button("Select all", action: selectAll)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.horizontal, 24).padding(.bottom, 16)
            }
        }
        .padding(.top, 20)
        .navigationTitle("A quieter day").navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Button("Select all", action: selectAll)
                Spacer()
                Button("Done") { focused = false }
            }
        }
        .task { if isCapturing { try? await Task.sleep(for: .milliseconds(400)); focused = true } }
        .accessibilityIdentifier("capture-ready")
    }
    private func selectAll() {
        focused = true
        selection = TextSelection(range: text.startIndex..<text.endIndex)
    }
}

#Preview { NavigationStack { TextEditorSelectionDemo() } }
