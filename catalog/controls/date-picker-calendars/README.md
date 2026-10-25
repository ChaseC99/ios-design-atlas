---
id: "date-picker-calendars"
title: "Date pickers in other calendars"
summary: "A native date picker can display Gregorian, Hebrew, or Islamic calendar components while keeping the same selected instant."
category: "Controls"
family: "Dates"
order: 1209
kind: "native"
demoMinIOS: "18.0"
swiftFile: "DatePickerCalendarsDemo.swift"
view: "DatePickerCalendarsDemo"
apis: ["DatePicker", "Calendar", "EnvironmentValues.calendar"]
tags: ["calendar", "hebrew", "islamic", "date"]
captureNavigation: true
---

# Date pickers in other calendars

A native date picker can display Gregorian, Hebrew, or Islamic calendar components while keeping the same selected instant.

## SwiftUI

```swift
import SwiftUI

struct HebrewDatePicker: View {
    @State private var date = Date()
    var body: some View {
        DatePicker("Date", selection: $date, displayedComponents: .date)
            .datePickerStyle(.graphical)
            .environment(\.calendar, Calendar(identifier: .hebrew))
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Date pickers in other calendars on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792902813.299.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Date pickers in other calendars on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792902830.31.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Date pickers in other calendars on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792902904.627.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](DatePickerCalendarsDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/swiftui/environmentvalues/calendar).
