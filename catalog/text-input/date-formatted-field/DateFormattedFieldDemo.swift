import SwiftUI

struct DateFormattedFieldDemo: View {
    @State private var date = Date(timeIntervalSince1970: 1_792_800_000)
    @FocusState private var focused: Bool
    private var format: Date.FormatStyle {
        Date.FormatStyle(date: .numeric, time: .omitted, locale: Locale(identifier: "en_US"), calendar: Calendar(identifier: .gregorian), timeZone: TimeZone(secondsFromGMT: 0)!)
    }
    var body: some View {
        Form {
            Section("Trip date") {
                TextField("Date", value: $date, format: format, prompt: Text("10/24/2026"))
                    .keyboardType(.numbersAndPunctuation)
                    .focused($focused)
                    .accessibilityIdentifier("capture-focus")
                    .onSubmit { focused = false }
                Text("Enter a date such as 10/24/2026, then finish editing.").font(.caption).foregroundStyle(.secondary)
            }
            Section("Parsed value") {
                Text(date.formatted(format)).font(.title2.bold()).monospacedDigit()
                Text("The field binds to a Date. Text that cannot be parsed does not replace the last valid date.").foregroundStyle(.secondary)
            }
            Section {
                Button("Reset date") { focused = false; date = Date(timeIntervalSince1970: 1_792_800_000) }
            }
        }
        .navigationTitle("A typed date")
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { focused = false }
            }
        }
        .accessibilityIdentifier("capture-ready")
    }
}
#Preview { NavigationStack { DateFormattedFieldDemo() } }
