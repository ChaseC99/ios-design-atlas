---
id: "date-formatted-field"
title: "Typed dates in text fields"
summary: "A formatted text field parses text into a Date and keeps the last valid value when input cannot be parsed."
category: "Text input"
family: "Formatting"
order: 1310
kind: "native"
demoMinIOS: "18.0"
swiftFile: "DateFormattedFieldDemo.swift"
view: "DateFormattedFieldDemo"
apis: ["TextField(value:format:)", "Date.FormatStyle", "keyboardType"]
tags: ["date", "parsing", "formatting", "keyboard"]
captureNavigation: true
captureKeyboard: true
---

# Typed dates in text fields

A formatted text field parses text into a Date and keeps the last valid value when input cannot be parsed.

## SwiftUI

```swift
import SwiftUI

struct TypedDate: View {
    @State private var date = Date()
    var body: some View {
        TextField("Date", value: $date, format: .dateTime.month().day().year())
            .keyboardType(.numbersAndPunctuation)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Typed dates in text fields on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792902637.42.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Typed dates in text fields on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792902673.864.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](DateFormattedFieldDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/swiftui/textfield).
