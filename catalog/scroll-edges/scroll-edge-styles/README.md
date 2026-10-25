---
id: "scroll-edge-styles"
title: "Scroll edge styles"
summary: "Soft, hard, and automatic edges around native bars."
category: "Scroll edges"
family: "Scroll edges"
order: 701
kind: "native"
demoMinIOS: "26.0"
swiftFile: "ScrollEdgeStylesDemo.swift"
view: "ScrollEdgeStylesDemo"
captureNavigation: true
captureStyle: "screen"
captureScroll: true
apis: ["scrollEdgeEffectStyle", "ScrollEdgeEffectStyle"]
tags: ["scroll", "bars", "contrast"]
featuredOS: [26, 27]
captureFocus: {"x": 0, "y": 0, "width": 1, "height": 0.28}
captureVariants: [{"id": "automatic-dark", "label": "Automatic", "code": ".scrollEdgeEffectStyle(.automatic, for: .top)", "appearance": "dark", "versions": [26, 27], "scroll": false}, {"id": "soft-dark", "label": "Soft", "code": ".scrollEdgeEffectStyle(.soft, for: .top)", "appearance": "dark", "versions": [27], "scroll": false}, {"id": "hard-dark", "label": "Hard", "code": ".scrollEdgeEffectStyle(.hard, for: .top)", "appearance": "dark", "versions": [27], "scroll": false}, {"id": "automatic-light", "label": "Automatic", "code": ".scrollEdgeEffectStyle(.automatic, for: .top)", "appearance": "light", "versions": [26, 27], "scroll": false}, {"id": "soft-light", "label": "Soft", "code": ".scrollEdgeEffectStyle(.soft, for: .top)", "appearance": "light", "versions": [27], "scroll": false}, {"id": "hard-light", "label": "Hard", "code": ".scrollEdgeEffectStyle(.hard, for: .top)", "appearance": "light", "versions": [27], "scroll": false}]
---

# Scroll edge styles

Scroll edge effects soften or separate content as it passes beneath system bars; the style can be set independently for each edge.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct SoftScrollEdges: View {
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(1...40, id: \.self) { number in
                    Text("Field note \(number)").padding()
                }
            }.frame(maxWidth: .infinity)
        }
        .scrollEdgeEffectStyle(.soft, for: .top)
        .scrollEdgeEffectStyle(.hard, for: .bottom)
        .navigationTitle("Field notes")
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Scroll edge styles on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766335.438.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Scroll edge styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768446.903.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ScrollEdgeStylesDemo.swift).

## Reference

[Apple: scrollEdgeEffectStyle](https://developer.apple.com/documentation/swiftui/scrolledgeeffectstyle).
