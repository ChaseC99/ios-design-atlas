---
id: "glass-button-style-effect"
title: "Glass button style or glass effect?"
summary: "Compare the padding and tint of two Save buttons over the same artwork."
oneChange: true
category: "Buttons"
family: "Glass buttons"
order: 1119
kind: "native"
demoMinIOS: "26.0"
swiftFile: "GlassButtonStyleEffectDemo.swift"
view: "GlassButtonStyleEffectDemo"
apis: ["buttonStyle(.glass)","glassEffect"]
tags: ["save button","padding","tint","glass style"]
captureNavigation: true
captureStyle: "screen"
captureFocus: {"x": 0.03, "y": 0.205, "width": 0.94, "height": 0.45}
captureVariants:
  - {id: default, label: "Same label and artwork", versions: [26, 27]}
recordingVariants:
  - {id: press, label: "Press each Save button", durationSeconds: 14, versions: [27]}
---

# Glass button style or glass effect?

Both buttons say Save and use the same tint. The glass button style supplies the control’s shape, padding, and press feedback. Applying the glass effect directly puts a glass surface around the existing label. Tap either button in the demo to save it.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct SaveButtons: View {
    @State private var saved = false
    var body: some View {
        VStack(spacing: 24) {
            Button("Save") { saved.toggle() }
                .buttonStyle(.glass)
            Button("Save") { saved.toggle() }
                .glassEffect()
            Text(saved ? "Saved" : "Ready")
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Glass button style or glass effect? on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-default-1794862122.111.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Glass button style or glass effect? on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-default-1794862914.273.png)
<!-- captures:end -->

## Recordings

<!-- recordings:start -->
### Press each Save button · iOS 27.0

iPhone 18 Pro · light appearance · Large text · 13.755 seconds

[Watch Press each Save button](recordings/ios-27-0-iphone-18-pro-press-1794863592491.mp4)
<!-- recordings:end -->

## Full example

[Open the complete runnable example](GlassButtonStyleEffectDemo.swift).
