import SwiftUI

struct DatePickerStylesDemo: View {
    @State private var date = Date(timeIntervalSince1970: 1_793_203_200) // October 28, 2026, 09:00 in Los Angeles.
    private let isCapturing = ProcessInfo.processInfo.arguments.contains("--capture")
    @State private var style = "Graphical"
    @State private var components = "Date"
    @State private var localeID = "en_US"
    @State private var zoneID = "America/Los_Angeles"
    private var displayed: DatePickerComponents {
        switch components {
        case "Time": .hourAndMinute
        case "Date and time": [.date, .hourAndMinute]
        default: .date
        }
    }
    private var picker: some View {
        DatePicker("Departure", selection: $date, displayedComponents: displayed)
            .environment(\.locale, Locale(identifier: localeID))
            .environment(\.timeZone, TimeZone(identifier: zoneID)!)
    }
    init() {
        let variant = ProcessInfo.processInfo.environment["ATLAS_VARIANT"] ?? "default"
        switch variant {
        case "compact-date": _style = State(initialValue: "Compact")
        case "wheel-date": _style = State(initialValue: "Wheel")
        case "wheel-time":
            _style = State(initialValue: "Wheel")
            _components = State(initialValue: "Time")
        case "graphical-date-time": _components = State(initialValue: "Date and time")
        default: break
        }
    }

    var body: some View {
        Form {
            Section("Departure") {
                switch style {
                case "Compact": picker.datePickerStyle(.compact)
                case "Wheel": picker.datePickerStyle(.wheel)
                default: picker.datePickerStyle(.graphical)
                }
            }
            if !isCapturing {
                Section("Presentation") {
                    Picker("Style", selection: $style) {
                        ForEach(["Compact", "Wheel", "Graphical"], id: \.self) { Text($0) }
                    }
                    Picker("Components", selection: $components) {
                        ForEach(style == "Graphical" ? ["Date", "Date and time"] : ["Date", "Time", "Date and time"], id: \.self) { Text($0) }
                    }
                    Picker("Locale", selection: $localeID) {
                        Text("English (US)").tag("en_US")
                        Text("German").tag("de_DE")
                        Text("Arabic (Saudi Arabia)").tag("ar_SA")
                    }
                    Picker("Time zone", selection: $zoneID) {
                        Text("Los Angeles").tag("America/Los_Angeles")
                        Text("Paris").tag("Europe/Paris")
                        Text("Tokyo").tag("Asia/Tokyo")
                    }
                }
            }
        }
        .onChange(of: style) { _, value in
            if value == "Graphical", components == "Time" { components = "Date" }
        }
        .navigationTitle("Date and time pickers")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
    }

}

#Preview { NavigationStack { DatePickerStylesDemo() } }
