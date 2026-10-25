import SwiftUI

struct DynamicTypeLayoutsDemo: View {
    @Environment(\.dynamicTypeSize) private var systemSize
    @Environment(\.legibilityWeight) private var systemLegibility
    @State private var size: DynamicTypeSize?
    @State private var bold = false
    private let isCapturing = ProcessInfo.processInfo.arguments.contains("--capture")
    init() {
        let variant = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] ?? "default"
        switch variant {
        case "large", "bold-text": _size = State(initialValue: .large)
        case "xxx-large": _size = State(initialValue: .xxxLarge)
        case "accessibility-three": _size = State(initialValue: .accessibility3)
        default: break
        }
        _bold = State(initialValue: variant == "bold-text")
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                if !isCapturing {
                    Picker("Text size", selection: $size) {
                        Text("System setting").tag(Optional<DynamicTypeSize>.none)
                        ForEach(DynamicTypeSize.allCases, id: \.self) { Text(String(describing: $0)).tag(Optional($0)) }
                    }
                    Toggle("Preview Bold Text", isOn: $bold)
                }
                DynamicTypeReadingCard()
                    .dynamicTypeSize(size ?? systemSize)
                    .environment(\.legibilityWeight, bold ? .bold : systemLegibility)
            }.padding(24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Made to grow").navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
    }
}

private struct DynamicTypeReadingCard: View {
    @State private var reading = false
    @State private var saved = false
    @Environment(\.dynamicTypeSize) private var size
    @ScaledMetric(relativeTo: .title) private var symbolSize = 28
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Image(systemName: "book.pages").font(.system(size: symbolSize)).foregroundStyle(.indigo).accessibilityHidden(true)
            Text("A quiet chapter.").font(.system(.title, design: .serif).weight(.semibold)).accessibilityAddTraits(.isHeader)
            Text("Make time for a good book.").font(.body)
            if reading { Text("The first chapter begins with a familiar path and a different way of looking at it.").font(.body) }
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 12) { actions }
                VStack(alignment: .leading, spacing: 12) { actions }
            }
        }
        .padding(24).background(.background, in: .rect(cornerRadius: 28))
    }
    @ViewBuilder private var actions: some View {
        Button(reading ? "Close" : "Read", systemImage: "book") { reading.toggle() }.buttonStyle(.borderedProminent)
        Button(saved ? "Saved" : "Save", systemImage: saved ? "bookmark.fill" : "bookmark") { saved.toggle() }.buttonStyle(.bordered)
    }
}

#Preview { NavigationStack { DynamicTypeLayoutsDemo() } }
