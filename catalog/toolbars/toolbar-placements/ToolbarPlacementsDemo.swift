import SwiftUI

struct ToolbarPlacementsDemo: View {
    private enum Arrangement: String, CaseIterable {
        case edges, principal, actions
        case inlineHeading = "inline-heading"
        case largeHeading = "large-heading"

        var title: String {
            switch self {
            case .edges: "Top and bottom edges"
            case .principal: "Principal and status"
            case .actions: "Action placements"
            case .inlineHeading: "Inline title and subtitle"
            case .largeHeading: "Large title and subtitle"
            }
        }

        static var supported: [Self] {
            if #available(iOS 27, *) { return allCases }
            if #available(iOS 26, *) { return [.edges, .principal, .inlineHeading, .largeHeading] }
            return [.edges, .principal]
        }
    }

    private let capturing = ProcessInfo.processInfo.arguments.contains("--capture")
    @State private var arrangement = Arrangement(rawValue: ProcessInfo.processInfo.environment["ATLAS_VARIANT"] ?? "") ?? .edges
    @State private var index = 0
    @State private var favorites: Set<Int> = []
    @State private var labeled = false
    private let titles = ["Blue hour", "Golden morning", "Still water"]
    private let colors: [Color] = [.indigo, .orange, .teal]

    private var study: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 20)
            RoundedRectangle(cornerRadius: 32).fill(colors[index].gradient)
                .overlay(Image(systemName: ["moon.stars", "sun.max", "water.waves"][index])
                    .font(.system(size: 84, weight: .ultraLight)).foregroundStyle(.white))
                .aspectRatio(0.9, contentMode: .fit)
            VStack(spacing: 8) {
                Text(titles[index]).font(.system(.title, design: .serif))
                Text("STUDY \(index + 1) / 3").font(.caption).tracking(2).foregroundStyle(.secondary)
            }
            if !capturing {
                Picker("Toolbar placement", selection: $arrangement) {
                    ForEach(Arrangement.supported, id: \.self) { Text($0.title).tag($0) }
                }
                .pickerStyle(.menu)
                Toggle("Show text labels", isOn: $labeled)
            }
            Spacer(minLength: 20)
        }.padding(28)
    }

    var body: some View {
        Group {
            if arrangement == .largeHeading, #available(iOS 26, *) {
                ScrollView { study.frame(maxWidth: .infinity) }
                    .navigationSubtitle("Volume 1")
            } else {
                study
            }
        }
        .navigationTitle("Light studies")
        .navigationBarTitleDisplayMode(arrangement == .largeHeading ? .large : .inline)
        .toolbar {
            switch arrangement {
            case .edges:
                ToolbarItem(placement: .topBarLeading) { firstButton }
                ToolbarItem(placement: .topBarTrailing) { saveButton }
                ToolbarItemGroup(placement: .bottomBar) {
                    Button { index = max(index - 1, 0) } label: { actionLabel("Previous", symbol: "chevron.left") }
                        .disabled(index == 0)
                    Spacer()
                    Text("\(index + 1) of 3").font(.subheadline).foregroundStyle(.secondary)
                    Spacer()
                    Button { index = min(index + 1, 2) } label: { actionLabel("Next", symbol: "chevron.right") }
                        .disabled(index == 2)
                }
            case .principal:
                ToolbarItem(placement: .principal) {
                    Picker("Collection", selection: $index) {
                        ForEach(titles.indices, id: \.self) { Text(titles[$0]).tag($0) }
                    }
                    .pickerStyle(.menu)
                }
                ToolbarItem(placement: .status) { Text("Study \(index + 1) of 3") }
            case .actions:
                if #available(iOS 27, *) {
                    ToolbarItem(placement: .navigation) { firstButton }
                    ToolbarItem(placement: .primaryAction) {
                        Button("Next", systemImage: "forward.end") { index = (index + 1) % titles.count }
                    }
                    ToolbarItem(placement: .topBarPinnedTrailing) { saveButton }
                }
            case .inlineHeading:
                if #available(iOS 26, *) {
                    ToolbarItem(placement: .title) { Text("Field notebook") }
                    ToolbarItem(placement: .subtitle) { Text("Light studies · Volume 1") }
                }
            case .largeHeading:
                if #available(iOS 26, *) {
                    ToolbarItem(placement: .largeTitle) {
                        Text("Field notebook").font(.largeTitle.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    ToolbarItem(placement: .largeSubtitle) {
                        Text("Light studies · Volume 1").foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }
        }
        .accessibilityIdentifier("capture-ready")
    }

    private var firstButton: some View {
        Button { index = 0 } label: { actionLabel("First", symbol: "backward.end") }
    }

    private var saveButton: some View {
        let saved = favorites.contains(index)
        return Button {
            if saved { favorites.remove(index) } else { favorites.insert(index) }
        } label: { actionLabel(saved ? "Unsave" : "Save", symbol: saved ? "bookmark.fill" : "bookmark") }
    }

    @ViewBuilder private func actionLabel(_ title: String, symbol: String) -> some View {
        if labeled { Label(title, systemImage: symbol).labelStyle(.titleAndIcon) }
        else { Label(title, systemImage: symbol).labelStyle(.iconOnly) }
    }
}
#Preview { NavigationStack { ToolbarPlacementsDemo() } }
