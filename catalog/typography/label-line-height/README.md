---
id: "label-line-height"
title: "Why does a one-line label look too high?"
summary: "See where the extra height goes when a label’s line height doubles."
oneChange: true
category: "Typography"
family: "Line height"
order: 1510
kind: "native"
demoMinIOS: "26.0"
swiftFile: "LabelLineHeightDemo.swift"
view: "LabelLineHeightDemo"
apis: ["lineHeight","firstTextBaseline"]
tags: ["label too high","text bounds","baseline","single line","line spacing"]
captureNavigation: true
captureStyle: "screen"
captureFocus: {"x":0,"y":0.135,"width":1,"height":0.67}
---

# Why does a one-line label look too high?

Doubling the line height leaves space below “Boarding.” The tinted rectangle shows the text bounds. The short rule sits on the first baseline. Compare the same label with one line and with a second line of text.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct BoardingLabel: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Boarding")
                .background(.mint.opacity(0.25))
            Text("Boarding")
                .lineHeight(.multiple(factor: 2))
                .background(.mint.opacity(0.25))
        }
        .font(.title2)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Why does a one-line label look too high? on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-default-1794862193.969.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Why does a one-line label look too high? on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-default-1794863003.238.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](LabelLineHeightDemo.swift).
