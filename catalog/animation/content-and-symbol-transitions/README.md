---
id: "content-and-symbol-transitions"
title: "Text and symbol changes"
summary: "Watch 19 turn into 20 with and without a numeric text transition."
oneChange: true
category: "Animation"
family: "Content changes"
order: 1804
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ContentSymbolTransitionsDemo.swift"
view: "ContentSymbolTransitionsDemo"
apis: ["contentTransition", "numericText", "symbolEffect", "replace"]
tags: ["rolling numbers", "counter", "text", "symbols", "bounce", "reduce-motion"]
captureNavigation: true
captureStyle: "screen"
recordingVariants:
  - {id: rolling-digits, label: "Rolling numbers · 19 to 20", code: ".contentTransition(.numericText(value: Double(count)))", durationSeconds: 6, versions: [18, 26, 27]}
---

# Text and symbol changes

How do you make a counter’s digits roll? Both numbers change from 19 to 20 in the same animation. Watch the right counter turn over when it gets `.contentTransition(.numericText(value: Double(count)))`. The demo also lets you compare symbol changes and try Reduce Motion.

## SwiftUI

```swift
import SwiftUI

struct NumericTransitionRecipe: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var count = 19
    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Text(count, format: .number)
                Text(count, format: .number)
                    .contentTransition(.numericText(value: Double(count)))
            }
            .font(.largeTitle).monospacedDigit()
            Button("Add one") {
                withAnimation(reduceMotion ? nil : .snappy) { count += 1 }
            }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Text and symbol changes on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792765522.903.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Text and symbol changes on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765424.941.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Text and symbol changes on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792767678.985.png)
<!-- captures:end -->

## Recordings

<!-- recordings:start -->
### Rolling numbers · 19 to 20 · iOS 26.5

iPhone 17 Pro · light appearance · Large text · 5.703 seconds

[Watch Rolling numbers · 19 to 20](recordings/ios-26-5-iphone-17-pro-rolling-digits-1794863090779.mp4)

### Rolling numbers · 19 to 20 · iOS 27.0

iPhone 18 Pro · light appearance · Large text · 5.77 seconds

[Watch Rolling numbers · 19 to 20](recordings/ios-27-0-iphone-18-pro-rolling-digits-1794863512040.mp4)

### Rolling numbers · 19 to 20 · iOS 18.2

iPhone 16 Pro · light appearance · Large text · 5.512 seconds

[Watch Rolling numbers · 19 to 20](recordings/ios-18-2-iphone-16-pro-rolling-digits-1794864313610.mp4)
<!-- recordings:end -->

## Full example

[Open the complete runnable example](ContentSymbolTransitionsDemo.swift).

## Reference

[Apple: motion](https://developer.apple.com/design/human-interface-guidelines/motion).
