import SwiftUI
import WidgetKit
import AppIntents

#if ATLAS_WIDGET_EXTENSION
struct AtlasSetLampIntent: SetValueIntent {
    static let title: LocalizedStringResource = "Set sample lamp"
    static let isDiscoverable = false
    @Parameter(title: "Lamp is on") var value: Bool
    @MainActor func perform() async throws -> some IntentResult {
        UserDefaults.standard.set(value, forKey: "atlas.control.lamp")
        return .result()
    }
}
struct AtlasLampProvider: ControlValueProvider {
    var previewValue: Bool { false }
    func currentValue() async throws -> Bool { UserDefaults.standard.bool(forKey: "atlas.control.lamp") }
}
struct AtlasLampControl: ControlWidget {
    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: "AtlasLampControl", provider: AtlasLampProvider()) { isOn in
            ControlWidgetToggle("Sample lamp", isOn: isOn, action: AtlasSetLampIntent()) { value in
                Label(value ? "On" : "Off", systemImage: value ? "lamp.desk.fill" : "lamp.desk")
            }.tint(.orange)
        }
        .displayName("Sample lamp")
        .description("Toggle a local UI sample. No real lights or Home devices are connected.")
    }
}
#else
struct ControlCenterDemo: View {
    @State private var isOn = false
    var body: some View {
        Form {
            Section("Content preview") {
                VStack(spacing: 16) {
                    Image(systemName: isOn ? "lamp.desk.fill" : "lamp.desk")
                        .font(.system(size: 64)).foregroundStyle(isOn ? .orange : .secondary)
                        .symbolEffect(.bounce, value: isOn)
                    Text(isOn ? "On" : "Off").font(.title2.bold())
                    Toggle("Sample lamp", isOn: $isOn)
                }.padding(.vertical, 20)
            }
            Section {
                Text("Open Control Center, choose Add a Control, and find Sample lamp under Atlas. Resize the installed control to compare its icon-only and labeled layouts.")
                Text("The control owns an independent local value in the extension. This preview does not control the installed control or any real device.").foregroundStyle(.secondary)
            }
        }.navigationTitle("Control Center")
    }
}
#Preview { NavigationStack { ControlCenterDemo() } }
#endif
