---
id: "numbers-dates-timers"
captureVariants:
  - {id: formats, label: "One value, two formats", code: "0.42.formatted(.percent)", versions: [18, 26, 27]}
title: "Numbers, dates, and timers"
summary: "Format the same 0.42 as a decimal and a percentage, then try dates and a running timer."
oneChange: true
category: "Typography"
family: "Formatting"
order: 1507
kind: "native"
demoMinIOS: "18.0"
swiftFile: "NumbersDatesTimersDemo.swift"
view: "NumbersDatesTimersDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
captureFocus: {x: 0.025, y: 0.14, width: 0.95, height: 0.14}
apis: ["FloatingPointFormatStyle", "monospacedDigit", "Date.FormatStyle", "contentTransition"]
tags: ["percent", "fraction", "format numbers", "numeric text", "relative dates", "timer"]
---

# Numbers, dates, and timers

How do you show 0.42 as 42%? With the US English locale, the number format produces 0.42 and the percent format produces 42%. Both use the same input. The full example also formats dates, distances, and a running timer.

## SwiftUI

```swift
import SwiftUI

struct FractionFormats: View {
    let value = 0.42
    let locale = Locale(identifier: "en_US")

    var body: some View {
        VStack {
            Text(value.formatted(.number.locale(locale)))
            Text(value.formatted(.percent.locale(locale)))
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Numbers, dates, and timers on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766285.721.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Numbers, dates, and timers on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766102.963.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Numbers, dates, and timers on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768231.469.png)

### iPhone 18 Pro · iOS 27.0

One value, two formats. light appearance; Large text; en_US.

![Numbers, dates, and timers on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-formats-1794862209.339.png)

### iPhone 17 Pro · iOS 26.5

One value, two formats. light appearance; Large text; en_US.

![Numbers, dates, and timers on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-formats-1794863017.573.png)

### iPhone 16 Pro · iOS 18.2

One value, two formats. light appearance; large text; en_US.

![Numbers, dates, and timers on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-iphone-16-pro-system-1794864376460.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](NumbersDatesTimersDemo.swift).

## Reference

[Apple: monospacedDigit](https://developer.apple.com/documentation/swiftui/view/monospaceddigit()).
