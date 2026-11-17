import SwiftUI

@available(iOS 26.0, *)
struct LabelLineHeightDemo: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                specimens("One line", text: "Boarding")
                specimens("Two lines", text: "Boarding\nat gate 12")
            }
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .navigationTitle("Line height")
        .accessibilityIdentifier("capture-ready")
    }

    private func specimens(_ heading: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(heading).font(.headline)
            sample(text, doubled: false)
            sample(text, doubled: true)
        }
    }

    private func sample(_ text: String, doubled: Bool) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(doubled ? "Double" : "Default").font(.caption).foregroundStyle(.secondary)
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Rectangle().fill(.teal).frame(width: 20, height: 1)
                    .alignmentGuide(.firstTextBaseline) { $0[.bottom] }
                Text(verbatim: text)
                    .font(.title2)
                    .lineHeight(doubled ? .multiple(factor: 2) : nil)
                    .background(.mint.opacity(0.25))
            }
        }
    }
}

#Preview { if #available(iOS 26.0, *) { NavigationStack { LabelLineHeightDemo() } } }
