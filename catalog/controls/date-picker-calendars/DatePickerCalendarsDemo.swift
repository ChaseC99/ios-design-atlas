import SwiftUI

struct DatePickerCalendarsDemo: View {
    private enum CalendarChoice: String, CaseIterable, Identifiable {
        case gregorian = "Gregorian", hebrew = "Hebrew", islamic = "Islamic civil"
        var id: String { rawValue }
        var calendar: Calendar {
            var result = Calendar(identifier: self == .gregorian ? .gregorian : self == .hebrew ? .hebrew : .islamicCivil)
            result.timeZone = TimeZone(secondsFromGMT: 0)!
            return result
        }
    }
    @State private var choice: CalendarChoice = .hebrew
    @State private var selectedDate = Date(timeIntervalSince1970: 1_792_800_000)
    private var gregorianFormat: Date.FormatStyle {
        Date.FormatStyle(date: .long, time: .omitted, locale: Locale(identifier: "en_US"), calendar: Calendar(identifier: .gregorian), timeZone: TimeZone(secondsFromGMT: 0)!)
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("One date, different calendars").font(.title2.bold())
                Picker("Calendar", selection: $choice) {
                    ForEach(CalendarChoice.allCases) { Text($0.rawValue).tag($0) }
                }.pickerStyle(.segmented)
                DatePicker("Choose a date", selection: $selectedDate, displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .environment(\.calendar, choice.calendar)
                    .environment(\.timeZone, TimeZone(secondsFromGMT: 0)!)
                    .padding(12)
                    .background(.background, in: RoundedRectangle(cornerRadius: 24))
                LabeledContent("Calendar", value: choice.rawValue)
                LabeledContent("Same date in Gregorian") {
                    Text(selectedDate.formatted(gregorianFormat))
                }
                Text("Changing the calendar changes the date components shown by the native picker. The selected Date remains the same instant.")
                    .font(.subheadline).foregroundStyle(.secondary)
            }.padding(22)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Calendar systems").navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("capture-ready")
    }
}
#Preview { NavigationStack { DatePickerCalendarsDemo() } }
