import SwiftUI

@available(iOS 26.0, *)
struct GlassButtonStyleEffectDemo: View {
    @State private var saved = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                sample("Glass button style", code: ".buttonStyle(.glass)") {
                    Button("Save", action: save).buttonStyle(.glass)
                }
                sample("Glass effect", code: ".glassEffect()") {
                    Button("Save", action: save).glassEffect()
                }
                Text(saved ? "Saved" : "Ready").font(.subheadline).foregroundStyle(.secondary)
            }.padding(24)
        }
        .navigationTitle("Glass buttons")
        .accessibilityIdentifier("capture-ready")
    }

    private func save() { saved.toggle() }

    private func sample<Control: View>(_ title: String, code: String, @ViewBuilder control: () -> Control) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)
            Text(code).font(.caption.monospaced()).foregroundStyle(.secondary)
            ZStack {
                LinearGradient(colors: [.mint, .cyan, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
                Circle().fill(.white.opacity(0.42)).frame(width: 110).offset(x: -46, y: 30)
                control()
            }
            .frame(maxWidth: .infinity).frame(height: 116)
            .clipShape(.rect(cornerRadius: 16))
        }
    }
}

#Preview { if #available(iOS 26.0, *) { NavigationStack { GlassButtonStyleEffectDemo() } } }
