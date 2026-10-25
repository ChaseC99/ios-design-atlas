import SwiftUI

struct NativeButtonStylesDemo: View {
    private let capturing = ProcessInfo.processInfo.arguments.contains("--capture")
    @State private var outcome = "Ready"
    @State private var capsule = true
    var body: some View {
        Form {
            Section("Emphasis") {
                Button("Automatic") { outcome = "Automatic selected" }.buttonStyle(.automatic)
                Button("Plain") { outcome = "Plain selected" }.buttonStyle(.plain)
                Button("Borderless") { outcome = "Borderless selected" }.buttonStyle(.borderless)
                Button("Bordered") { outcome = "Bordered selected" }.buttonStyle(.bordered)
                Button("Prominent") { outcome = "Prominent selected" }.buttonStyle(.borderedProminent)
            }
            Section("Sizes") {
                HStack(alignment: .center, spacing: 16) {
                    Button("Small") { outcome = "Small selected" }.controlSize(.small)
                    Button("Regular") { outcome = "Regular selected" }.controlSize(.regular)
                    Button("Large") { outcome = "Large selected" }.controlSize(.large)
                }.buttonStyle(.bordered)
            }
            Section("Shape") {
                if capturing {
                    Button("Rounded rectangle") {}.buttonStyle(.borderedProminent)
                        .controlSize(.large).buttonBorderShape(.roundedRectangle)
                } else {
                    Toggle("Capsule border", isOn: $capsule)
                }
                Button(capturing ? "Capsule" : "Save collection") { outcome = "Collection saved" }
                    .buttonStyle(.borderedProminent).controlSize(.large)
                    .buttonBorderShape(capsule ? .capsule : .roundedRectangle)
            }
            if !capturing { Section { Text(outcome).foregroundStyle(.secondary) } }
        }
        .navigationTitle("Native button styles")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
    }

}

#Preview { NavigationStack { NativeButtonStylesDemo() } }
