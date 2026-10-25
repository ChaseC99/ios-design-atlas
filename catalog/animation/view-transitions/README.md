---
id: "view-transitions"
title: "Insertion and removal transitions"
summary: "Explain how content enters and leaves."
category: "Animation"
family: "Transitions"
order: 1802
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ViewTransitionsDemo.swift"
view: "ViewTransitionsDemo"
apis: ["transition", "AnyTransition", "asymmetric", "withAnimation"]
tags: ["insertion", "removal", "opacity", "scale", "reduce-motion"]
captureNavigation: true
captureStyle: "screen"
featuredOS: [27]
recordingVariants:
  - {"id": "fade", "label": "Fade", "durationSeconds": 8, "versions": [27], "code": ".transition(.opacity)"}
  - {"id": "scale", "label": "Scale and fade", "durationSeconds": 8, "versions": [27], "code": ".transition(.scale(scale: 0.85).combined(with: .opacity))"}
  - {"id": "slide", "label": "Slide and fade", "durationSeconds": 8, "versions": [27], "code": ".transition(.move(edge: .trailing).combined(with: .opacity))"}
  - {"id": "asymmetric", "label": "Asymmetric insertion and removal", "durationSeconds": 8, "versions": [27], "code": ".transition(.asymmetric(insertion: .move(edge: .bottom).combined(with: .opacity), removal: .scale(scale: 0.85).combined(with: .opacity)))"}
  - {"id": "reduced-motion", "label": "Reduce Motion · short fade", "durationSeconds": 8, "versions": [27], "code": ".transition(.opacity)"}
---

# Insertion and removal transitions

A transition defines how conditional content enters or leaves a view hierarchy. Asymmetric transitions give insertion and removal different treatments, with an opacity-only alternative for reduced motion; the recordings show both insertion and removal with a pause at each endpoint.

## SwiftUI

```swift
import SwiftUI

struct ViewTransitionRecipe: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var visible = true
    var body: some View {
        VStack(spacing: 24) {
            if visible {
                Text("Saved for later").padding(24)
                    .background(.teal.opacity(0.12), in: RoundedRectangle(cornerRadius: 20))
                    .transition(reduceMotion ? .opacity : .move(edge: .bottom).combined(with: .opacity))
            }
            Button("Toggle card") {
                withAnimation(.easeInOut(duration: 0.3)) { visible.toggle() }
            }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Insertion and removal transitions on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766961.272.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Insertion and removal transitions on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766698.483.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Insertion and removal transitions on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768871.889.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ViewTransitionsDemo.swift).

## Reference

[Apple: motion](https://developer.apple.com/design/human-interface-guidelines/motion).
