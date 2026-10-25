import SwiftUI

struct ViewTransitionsDemo: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var visible = true
    @State private var style = ["fade": "Fade", "scale": "Scale", "slide": "Slide", "asymmetric": "Asymmetric"][ProcessInfo.processInfo.environment["ATLAS_VARIANT"] ?? ""] ?? "Asymmetric"
    @State private var previewReducedMotion = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == "reduced-motion"
    private let isRecording = ProcessInfo.processInfo.environment["ATLAS_RECORDING"] == "1"
    private var reducesMotion: Bool { reduceMotion || previewReducedMotion }
    private var transition: AnyTransition {
        if reducesMotion { return .opacity }
        switch style {
        case "Fade": return .opacity
        case "Scale": return .scale(scale: 0.85).combined(with: .opacity)
        case "Slide": return .move(edge: .trailing).combined(with: .opacity)
        default: return .asymmetric(insertion: .move(edge: .bottom).combined(with: .opacity),
                                    removal: .scale(scale: 0.85).combined(with: .opacity))
        }
    }
    var body: some View {
        Group {
            if isRecording {
                VStack(alignment: .leading, spacing: 24) {
                    Text(reducesMotion ? "Reduced motion · opacity" : style)
                        .font(.system(.largeTitle, design: .serif))
                    Text(reducesMotion ? "0.15-second fade" : "Insertion and removal · 0.45 seconds")
                        .font(.subheadline).foregroundStyle(.secondary)
                    transitionCanvas
                    Spacer(minLength: 0)
                }.padding(28).frame(maxWidth: 600).frame(maxWidth: .infinity)
            } else { interactiveContent }
        }
        .navigationTitle("Insertion and removal transitions")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
        .task {
            guard isRecording else { return }
            do {
                try await Task.sleep(for: .seconds(1.2))
                while !Task.isCancelled {
                    toggleVisibility()
                    try await Task.sleep(for: .seconds(1.6))
                }
            } catch { /* Leaving the view cancels its recording loop. */ }
        }
    }

    private var interactiveContent: some View {
        Form {
            Section {
                transitionCanvas
                Button(visible ? "Remove card" : "Insert card") {
                    toggleVisibility()
                }.buttonStyle(.borderedProminent)
            }
            Section("Transition") {
                Picker("Style", selection: $style) {
                    ForEach(["Asymmetric", "Fade", "Scale", "Slide"], id: \.self) { Text($0) }
                }
                Toggle("Preview reduced motion", isOn: $previewReducedMotion)
            }
        }
    }

    private var transitionCanvas: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24).fill(.secondary.opacity(0.05))
            if visible {
                VStack(alignment: .leading, spacing: 18) {
                    Image(systemName: "bookmark.fill").font(.largeTitle).foregroundStyle(.teal)
                    Text("Saved for a slower day").font(.title2.bold())
                    Text("The coastal path is waiting.").foregroundStyle(.secondary)
                }
                .padding(24).frame(maxWidth: .infinity, alignment: .leading)
                .background(.teal.opacity(0.1), in: RoundedRectangle(cornerRadius: 24))
                .transition(transition)
                .zIndex(1)
            }
        }.frame(height: 220).clipped()
    }

    private func toggleVisibility() {
        withAnimation(reducesMotion ? .easeInOut(duration: 0.15) : .spring(duration: 0.45)) {
            visible.toggle()
        }
    }
}

#Preview { NavigationStack { ViewTransitionsDemo() } }
