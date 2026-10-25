import SwiftUI

struct PickerStylesDemo: View {
    @State private var style = "Segmented"
    @State private var selection = "Relaxed"
    @State private var longLabels = false
    private let isCapturing = ProcessInfo.processInfo.arguments.contains("--capture")
    private let values = ["Relaxed", "Steady", "Brisk"]
    private var picker: some View {
        Picker("Walking pace", selection: $selection) {
            ForEach(values, id: \.self) { value in
                Text(longLabels ? "\(value) · Enjoy the scenery" : value).tag(value)
            }
        }
        .accessibilityIdentifier("capture-open")
    }
    init() {
        let variant = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] ?? "default"
        switch variant {
        case "menu", "menu-open": _style = State(initialValue: "Menu")
        case "wheel": _style = State(initialValue: "Wheel")
        case "inline": _style = State(initialValue: "Inline")
        case "navigation-options": _style = State(initialValue: "Navigation")
        default: break
        }
    }

    var body: some View {
        Form {
            Section("Walking pace") {
                switch style {
                case "Menu": picker.pickerStyle(.menu)
                case "Wheel": picker.pickerStyle(.wheel)
                case "Inline": picker.pickerStyle(.inline)
                case "Navigation": picker.pickerStyle(.navigationLink)
                default: picker.pickerStyle(.segmented)
                }
            }
            if !isCapturing {
                Section("Presentation") {
                    Picker("Style", selection: $style) {
                        ForEach(["Segmented", "Menu", "Wheel", "Inline", "Navigation"], id: \.self) { Text($0) }
                    }
                    Toggle("Long option labels", isOn: $longLabels)
                    LabeledContent("Selected pace", value: selection)
                }
            }
        }
        .navigationTitle("Picker styles")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
    }

}

#Preview { NavigationStack { PickerStylesDemo() } }
