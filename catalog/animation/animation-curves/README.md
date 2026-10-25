---
id: "animation-curves"
title: "Springs and timing curves"
summary: "Give a state change its pace and character."
category: "Animation"
family: "Animation basics"
order: 1801
kind: "native"
demoMinIOS: "18.0"
swiftFile: "AnimationCurvesDemo.swift"
view: "AnimationCurvesDemo"
apis: ["withAnimation", "animation", "spring", "easeInOut"]
tags: ["spring", "timing", "implicit", "explicit", "interrupted", "reduce-motion"]
captureNavigation: true
captureStyle: "screen"
featuredOS: [27]
recordingVariants:
  - {"id": "curves", "label": "Spring · ease in out · linear", "durationSeconds": 8, "versions": [27]}
  - {"id": "reduced-motion", "label": "Reduce Motion · immediate changes", "durationSeconds": 8, "versions": [27]}
---

# Springs and timing curves

Animation interpolates a view between state changes. Springs and timing curves create different pacing, and a new target can interrupt an animation already in progress; the recordings compare synchronized spring, ease-in-out, and linear movement over the same distance.

## SwiftUI

```swift
import SwiftUI

struct AnimationCurveRecipe: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var moved = false
    var body: some View {
        VStack(spacing: 32) {
            Circle().fill(.teal).frame(width: 72, height: 72)
                .offset(x: moved ? 80 : -80)
            Button("Move") {
                withAnimation(reduceMotion ? nil : .spring(duration: 0.6, bounce: 0.3)) {
                    moved.toggle()
                }
            }
        }.padding(40)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Springs and timing curves on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792765377.193.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Springs and timing curves on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765332.505.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Springs and timing curves on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792767569.927.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](AnimationCurvesDemo.swift).

## Reference

[Apple: motion](https://developer.apple.com/design/human-interface-guidelines/motion).
