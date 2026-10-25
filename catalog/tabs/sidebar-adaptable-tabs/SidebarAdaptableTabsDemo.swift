import SwiftUI

struct SidebarAdaptableTabsDemo: View {
    @State private var selected = "library"
    init() {
        let variant = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] ?? ""
        _prefersSidebar = State(initialValue: variant == "sidebar")
    }

    @State private var prefersSidebar = false
    @AppStorage("atlas.sidebar-tabs.customization") private var customization = TabViewCustomization()
    private let isCapturing = ProcessInfo.processInfo.arguments.contains("--capture")
    var body: some View {
        TabView(selection: $selected) {
            Tab("Library", systemImage: "books.vertical", value: "library") { destination("Library", symbol: "books.vertical") }
                .customizationID("library")
            Tab("Favorites", systemImage: "star", value: "favorites") { destination("Favorites", symbol: "star") }
                .customizationID("favorites")
            TabSection("Collections") {
                Tab("Travel", systemImage: "map", value: "travel") { destination("Travel", symbol: "map") }.customizationID("travel")
                Tab("Ideas", systemImage: "lightbulb", value: "ideas") { destination("Ideas", symbol: "lightbulb") }.customizationID("ideas")
                Tab("Recipes", systemImage: "fork.knife", value: "recipes") { destination("Recipes", symbol: "fork.knife") }.customizationID("recipes")
            }.customizationID("collections")
        }
        .tabViewStyle(.sidebarAdaptable)
        .defaultAdaptableTabBarPlacement(prefersSidebar ? .sidebar : .tabBar)
        .id(prefersSidebar)
        .tabViewCustomization(isCapturing ? .constant(TabViewCustomization()) : $customization)
        .tabViewSidebarHeader {
            Label("ATLAS LIBRARY", systemImage: "square.stack.3d.up").font(.caption.weight(.bold)).padding(.vertical)
        }
        .accessibilityIdentifier("capture-ready")
    }
    private func destination(_ title: String, symbol: String) -> some View {
        NavigationStack {
            List {
                if !isCapturing {
                    Section("Placement") {
                        Toggle("Prefer sidebar", isOn: $prefersSidebar)
                    }
                }
                Section {
                    Label(title, systemImage: symbol).font(.largeTitle).padding(.vertical, 20)
                }
                Section("Recently added") {
                    ForEach(["A little inspiration", "Places worth keeping", "Notes for another day"], id: \.self) { item in
                        NavigationLink(item) { Text(item).font(.title).padding().navigationTitle(item) }
                    }
                }
            }.navigationTitle(title)
        }
    }
}

#Preview { SidebarAdaptableTabsDemo() }
