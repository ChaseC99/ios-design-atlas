import SwiftUI

@available(iOS 26.0, *)
struct ConcentricShapesDemo: View {
    private let capturing = ProcessInfo.processInfo.arguments.contains("--capture")
    @State private var inset = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == "inset-28" ? 28.0 : 8.0
    @State private var shadow = true
    @State private var border = true
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                ZStack {
                    LinearGradient(colors: [.teal, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
                    Image(systemName: "leaf").font(.system(size: 58, weight: .light)).foregroundStyle(.white)
                }
                .clipShape(ConcentricRectangle())
                .padding(inset)
                .frame(height: 210)
                .background(.background, in: RoundedRectangle(cornerRadius: 40))
                .containerShape(RoundedRectangle(cornerRadius: 40))
                .overlay(RoundedRectangle(cornerRadius: 40).strokeBorder(Color.primary.opacity(border ? 0.24 : 0), lineWidth: 1))
                .shadow(color: .black.opacity(shadow ? 0.12 : 0), radius: 10, y: 5)
                if !capturing {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Inset: \(Int(inset)) pt").font(.caption)
                        Slider(value: $inset, in: 8...28, step: 2)
                        Toggle("Border", isOn: $border)
                        Toggle("Shadow", isOn: $shadow)
                    }
                }
            }.padding(28).frame(maxWidth: 600)
        }.background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Corners and surfaces").navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
    }
}
#Preview { if #available(iOS 26.0, *) { NavigationStack { ConcentricShapesDemo() } } }
