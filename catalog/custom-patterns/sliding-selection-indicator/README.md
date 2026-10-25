---
id: "sliding-selection-indicator"
title: "A sliding selection indicator"
summary: "Move one visual selection between custom segments."
category: "Custom patterns"
family: "Selection patterns"
order: 3407
kind: "custom"
demoMinIOS: "18.0"
swiftFile: "SlidingSelectionIndicatorDemo.swift"
view: "SlidingSelectionIndicatorDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["matchedGeometryEffect", "Namespace", "Picker"]
tags: ["custom", "Sarun", "segmented control"]
---

# A sliding selection indicator

An original selection indicator inspired by Sarun’s [A first look at matchedGeometryEffect](https://sarunw.com/posts/a-first-look-at-matchedgeometryeffect/) (1 July 2020). Use a native segmented `Picker` when standard styling fits; this sample customizes the geometry and keeps button accessibility.

## SwiftUI

```swift
import SwiftUI

struct SlidingSegments: View {
    @Namespace private var indicator
    @State private var selected = "Read"
    var body: some View {
        HStack {
            ForEach(["Read", "Listen", "Watch"], id: \.self) { item in
                Button { withAnimation(.snappy) { selected = item } } label: {
                    Text(item).padding(.horizontal, 20).padding(.vertical, 14)
                        .foregroundStyle(selected == item ? .white : .primary)
                        .background {
                            if selected == item { Capsule().fill(.teal).matchedGeometryEffect(id: "active", in: indicator) }
                        }
                }.buttonStyle(.plain).accessibilityAddTraits(selected == item ? .isSelected : [])
            }
        }.padding(5).background(.teal.opacity(0.08), in: Capsule())
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![A sliding selection indicator on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771084.792.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![A sliding selection indicator on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771936.976.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![A sliding selection indicator on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772215.132.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SlidingSelectionIndicatorDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/swiftui/view/matchedgeometryeffect(id:in:properties:anchor:issource:)).
