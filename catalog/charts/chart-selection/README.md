---
id: "chart-selection"
title: "Chart selection and scrubbing"
summary: "Native chart selection maps a gesture to a domain value that drives a visible annotation."
category: "Charts"
family: "Charts"
order: 2802
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ChartSelectionDemo.swift"
view: "ChartSelectionDemo"
captureNavigation: true
ownsNavigation: false
apis: ["Chart", "chartXSelection", "RuleMark", "PointMark", "annotation"]
tags: ["selection", "scrubbing", "annotations", "line chart"]
---

# Chart selection and scrubbing

Native chart selection maps a gesture to a domain value that drives a visible annotation.

## SwiftUI

```swift
import SwiftUI
import Charts

struct SelectedReadingChart: View {
    @State private var selectedDay: Int? = 3
    let values = [20, 24, 21, 28, 25]
    var body: some View {
        Chart {
            ForEach(values.indices, id: \.self) { day in
                LineMark(x: .value("Day", day), y: .value("Value", values[day]))
            }
            if let day = selectedDay, values.indices.contains(day) {
                RuleMark(x: .value("Day", day))
                    .annotation(position: .top) { Text("\(values[day])") }
            }
        }
        .chartXSelection(value: $selectedDay)
        .frame(height: 240)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Chart selection and scrubbing on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792770555.733.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Chart selection and scrubbing on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771424.611.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Chart selection and scrubbing on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792771461.248.png)
<!-- captures:end -->

## Example notes

The chart uses fixed, fictional sample data. VoiceOver and direct manipulation still require manual device review.

## Full example

[Open the complete runnable example](ChartSelectionDemo.swift).

## Reference

[Apple: Chart](https://developer.apple.com/documentation/charts/chart).
