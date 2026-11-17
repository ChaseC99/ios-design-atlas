---
id: "glass-containers"
captureVariants:
  - {id: apart, label: "Container spacing · 0 pt", code: "GlassEffectContainer(spacing: 0)", versions: [26, 27]}
  - {id: blend, label: "Container spacing · 48 pt", code: "GlassEffectContainer(spacing: 48)", versions: [26, 27]}
captureFocus: {"x": 0.06, "y": 0.46, "width": 0.88, "height": 0.18}
title: "Joining glass elements"
summary: "Keep the controls 12 points apart. Change the container spacing to see their glass surfaces join."
oneChange: true
category: "Materials"
family: "Liquid Glass"
order: 805
kind: "native"
demoMinIOS: "26.0"
swiftFile: "GlassContainersDemo.swift"
view: "GlassContainersDemo"
captureNavigation: true
captureStyle: "screen"
apis: ["GlassEffectContainer", "glassEffectUnion"]
tags: ["spacing", "union", "joining"]
---

# Joining glass elements

The three controls stay 12 points apart. Change only the container spacing from 0 to 48 points and look at the glass between neighboring circles. Each control keeps its own identity in both captures.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct JoinedGlass: View {
    var body: some View {
        GlassEffectContainer(spacing: 48) {
            HStack(spacing: 12) {
                ForEach(["sun.max", "moon"], id: \.self) { symbol in
                    Image(systemName: symbol).font(.title)
                        .frame(width: 64, height: 64)
                        .glassEffect(in: Circle())
                }
            }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Joining glass elements on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792762710.041.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Joining glass elements on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765598.698.png)

### iPhone 18 Pro · iOS 27.0

Container spacing · 0 pt. light appearance; Large text; en_US.

![Joining glass elements on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-apart-1794862138.653.png)

### iPhone 18 Pro · iOS 27.0

Container spacing · 48 pt. light appearance; Large text; en_US.

![Joining glass elements on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-blend-1794862162.413.png)

### iPhone 17 Pro · iOS 26.5

Container spacing · 0 pt. light appearance; Large text; en_US.

![Joining glass elements on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-apart-1794862926.808.png)

### iPhone 17 Pro · iOS 26.5

Container spacing · 48 pt. light appearance; Large text; en_US.

![Joining glass elements on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-blend-1794862964.91.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](GlassContainersDemo.swift).

## Reference

[Apple: GlassEffectContainer](https://developer.apple.com/documentation/swiftui/glasseffectcontainer).
