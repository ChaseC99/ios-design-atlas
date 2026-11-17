---
id: "text-spacing-baselines"
title: "Spacing and baselines"
summary: "Give the same three lines of type 0 or 12 extra points between baselines."
oneChange: true
captureVariants:
  - {"id": "normal", "label": "No extra space", "code": ".lineSpacing(0)", "versions": [18, 26, 27]}
  - {"id": "loose", "label": "12 pt extra space", "code": ".lineSpacing(12)", "versions": [18, 26, 27]}
captureFocus: {"x": 0.19, "y": 0.15, "width": 0.66, "height": 0.16}
category: "Typography"
family: "Layout"
order: 1505
kind: "native"
demoMinIOS: "18.0"
swiftFile: "TextSpacingBaselinesDemo.swift"
view: "TextSpacingBaselinesDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["tracking", "kerning", "lineSpacing", "firstTextBaseline"]
tags: ["baseline", "leading", "letter spacing"]
---

# Spacing and baselines

Compare the three lines of the same 24-point serif text. Adding 12 points of line spacing opens each of the two gaps. The letterforms stay the same size; the mint background shows how much taller the text becomes.

## SwiftUI

```swift
import SwiftUI

struct HerbNote: View {
    let gap: CGFloat // Try 0, then 12.
    var body: some View {
        Text("After the rain,\nthe garden smells\nlike rosemary.")
            .font(.system(size: 24, design: .serif))
            .lineSpacing(gap)
            .background(.teal.opacity(0.12))
    }
}
```

## Usage guide

### Why does one line look too high?

Compare [default and doubled line height on the same label](../label-line-height/README.md).

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766901.592.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766631.307.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768770.898.png)

### iPhone 18 Pro · iOS 27.0

12 pt extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-loose-1794865410.579.png)

### iPhone 18 Pro · iOS 27.0

No extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-normal-1794865430.579.png)

### iPhone Duo · iOS 27.1

12 pt extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-loose-1794865724.985.png)

### iPhone Duo · iOS 27.1

No extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-normal-1794865735.725.png)

### iPhone 17 Pro · iOS 26.5

12 pt extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-loose-1794866068.911.png)

### iPhone 17 Pro · iOS 26.5

No extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-normal-1794866077.934.png)

### iPhone 16 Pro · iOS 18.2

12 pt extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-atlas-swift-configurations-18-2-loose-1794866059.812.png)

### iPhone 16 Pro · iOS 18.2

No extra space. light appearance; Large text; en_US.

![Spacing and baselines on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-atlas-swift-configurations-18-2-normal-1794866093.215.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](TextSpacingBaselinesDemo.swift).

## Reference

[Apple: tracking](https://developer.apple.com/documentation/swiftui/view/linespacing(_:)).
