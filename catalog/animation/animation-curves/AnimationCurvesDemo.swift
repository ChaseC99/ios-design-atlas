import SwiftUI

struct AnimationCurvesDemo: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var moved = false
    @State private var curve = "Spring"
    @State private var duration = 0.75
    @State private var implicit = false
    @State private var previewReducedMotion = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] == "reduced-motion"
    private let isRecording = ProcessInfo.processInfo.environment["ATLAS_RECORDING"] == "1"
    private var reducesMotion: Bool { reduceMotion || previewReducedMotion }
    private var animation: Animation {
        switch curve {
        case "Smooth": .smooth(duration: duration)
        case "Ease in out": .easeInOut(duration: duration)
        case "Linear": .linear(duration: duration)
        default: .spring(duration: duration, bounce: 0.35)
        }
    }
    var body: some View {
        Group {
            if isRecording { recordingContent }
            else { interactiveContent }
        }
        .navigationTitle("Springs and timing curves")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
        .task {
            guard isRecording else { return }
            do {
                try await Task.sleep(for: .seconds(1.2))
                while !Task.isCancelled {
                    moved.toggle()
                    try await Task.sleep(for: .seconds(1.8))
                }
            } catch { /* Leaving the view cancels its recording loop. */ }
        }
    }

    private var interactiveContent: some View {
        Form {
            Section {
                movingCard
                Button(moved ? "Move back" : "Move across") {
                    if implicit { moved.toggle() }
                    else { withAnimation(reducesMotion ? nil : animation) { moved.toggle() } }
                }.buttonStyle(.borderedProminent)
            }
            Section("Motion") {
                Picker("Curve", selection: $curve) {
                    ForEach(["Spring", "Smooth", "Ease in out", "Linear"], id: \.self) { Text($0) }
                }
                Slider(value: $duration, in: 0.25...1.5, step: 0.25) { Text("Duration") }
                LabeledContent("Duration", value: "\(duration.formatted()) s")
                Toggle("Value-scoped animation", isOn: $implicit)
                Toggle("Preview reduced motion", isOn: $previewReducedMotion)
            }
        }
    }

    private var recordingContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                Text(reducesMotion ? "Reduced motion" : "Same distance. Different timing.")
                    .font(.system(.title, design: .serif))
                Text(reducesMotion ? "Immediate changes for all three curves." : "0.75 seconds · Synchronized starts")
                    .font(.subheadline).foregroundStyle(.secondary)
                timingRow("Spring", code: ".spring(duration: 0.75, bounce: 0.35)", animation: .spring(duration: 0.75, bounce: 0.35))
                timingRow("Ease in out", code: ".easeInOut(duration: 0.75)", animation: .easeInOut(duration: 0.75))
                timingRow("Linear", code: ".linear(duration: 0.75)", animation: .linear(duration: 0.75))
            }.padding(28).frame(maxWidth: 600).frame(maxWidth: .infinity)
        }
    }

    private func timingRow(_ title: String, code: String, animation: Animation) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.headline)
            Text(code).font(.caption.monospaced()).foregroundStyle(.secondary)
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule().fill(.teal.opacity(0.08)).frame(height: 4)
                    RoundedRectangle(cornerRadius: 16).fill(.teal.gradient)
                        .frame(width: 52, height: 52)
                        .overlay { Image(systemName: "leaf.fill").foregroundStyle(.white) }
                        .offset(x: moved ? max(0, proxy.size.width - 52) : 0)
                        .animation(reducesMotion ? nil : animation, value: moved)
                }.frame(height: 64)
            }.frame(height: 64)
        }
    }

    @ViewBuilder private var movingCard: some View {
        if implicit {
            card.animation(reducesMotion ? nil : animation, value: moved)
        } else {
            card
        }
    }

    private var card: some View {
        RoundedRectangle(cornerRadius: 24).fill(.teal.gradient)
            .frame(width: 80, height: 80)
            .overlay { Image(systemName: "leaf.fill").font(.title).foregroundStyle(.white) }
            .offset(x: moved ? 90 : -90)
            .frame(maxWidth: .infinity, minHeight: 200)
    }
}

#Preview { NavigationStack { AnimationCurvesDemo() } }
