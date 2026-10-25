---
id: "expandable-trip-card"
title: "An expandable card"
summary: "Reveal the useful details inside a compact trip card."
category: "Custom patterns"
family: "Disclosure patterns"
order: 3401
kind: "custom"
demoMinIOS: "18.0"
swiftFile: "ExpandableTripCardDemo.swift"
view: "ExpandableTripCardDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["Button", "withAnimation", "transition"]
tags: ["custom", "expandable", "disclosure"]
---

# An expandable card

A custom card reveals details without leaving its context. Use `DisclosureGroup` when a standard disclosure row fits the interface.

## SwiftUI

```swift
import SwiftUI

struct ExpandableCard: View {
    @State private var expanded = false
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Button {
                withAnimation(.snappy) { expanded.toggle() }
            } label: {
                HStack { Text("Trip details"); Spacer(); Image(systemName: expanded ? "chevron.up" : "chevron.down") }
                    .contentShape(Rectangle())
            }.buttonStyle(.plain).accessibilityValue(expanded ? "Expanded" : "Collapsed")
            if expanded { Text("Four stops along the coast.").transition(.opacity) }
        }.padding(24).background(.teal.opacity(0.1), in: .rect(cornerRadius: 24))
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![An expandable card on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792770630.023.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![An expandable card on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771493.746.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![An expandable card on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792771556.553.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ExpandableTripCardDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/swiftui/disclosuregroup).
