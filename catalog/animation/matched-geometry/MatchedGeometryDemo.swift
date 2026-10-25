import SwiftUI

struct MatchedGeometryDemo: View {
    private let isCapturing = ProcessInfo.processInfo.arguments.contains("--capture")
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var geometry
    @State private var expanded = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == "expanded"
    @State private var previewReducedMotion = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == "reduced-motion"
    private let isRecording = ProcessInfo.processInfo.environment["ATLAS_RECORDING"] == "1"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                if isRecording {
                    Text(reduceMotion || previewReducedMotion ? "Reduced motion · immediate layout" : "Compact ↔ Expanded · 0.6-second spring")
                        .font(.subheadline).foregroundStyle(.secondary)
                }
                ZStack(alignment: .topLeading) {
                    if expanded {
                        VStack(alignment: .leading, spacing: 24) {
                            artwork.matchedGeometryEffect(id: "art", in: geometry).frame(height: 180)
                            Text("A quieter morning").font(.title.bold()).matchedGeometryEffect(id: "title", in: geometry)
                            Text("Take the coastal path before the town wakes up.").font(.title3).foregroundStyle(.secondary)
                        }
                    } else {
                        HStack(spacing: 20) {
                            artwork.matchedGeometryEffect(id: "art", in: geometry).frame(width: 88, height: 88)
                            Text("A quieter morning").font(.headline).matchedGeometryEffect(id: "title", in: geometry)
                        }
                    }
                }.frame(maxWidth: .infinity, minHeight: 340, alignment: .topLeading)
                if !isRecording {
                    Button(expanded ? "Show compact card" : "Expand card") { toggleExpanded() }
                        .buttonStyle(.borderedProminent)
                    Toggle("Preview reduced motion", isOn: $previewReducedMotion)
                }
            }.padding(28).frame(maxWidth: 600).frame(maxWidth: .infinity)
        }
        .navigationTitle("Matched geometry")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
        .task {
            if isRecording {
                expanded = false
                do {
                    try await Task.sleep(for: .seconds(1.2))
                    while !Task.isCancelled {
                        toggleExpanded()
                        try await Task.sleep(for: .seconds(2))
                    }
                } catch { /* Leaving the view cancels its recording loop. */ }
            } else if isCapturing && ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == nil {
                expanded = true
            }
        }
    }
    private func toggleExpanded() {
        withAnimation(reduceMotion || previewReducedMotion ? nil : .spring(duration: 0.6, bounce: 0.12)) {
            expanded.toggle()
        }
    }
    private var artwork: some View {
        RoundedRectangle(cornerRadius: 24).fill(.orange.opacity(0.15))
            .overlay { Image(systemName: "sun.horizon.fill").font(.system(size: expanded ? 72 : 36)).foregroundStyle(.orange) }
    }
}

#Preview { NavigationStack { MatchedGeometryDemo() } }
