---
id: "scroll-content-margins"
title: "Content and indicator margins"
summary: "Move the reading column 32 points inward, or let the Duo supply its horizontal margins."
oneChange: true
captureFocus: {x: 0, y: 0.13, width: 1, height: 0.49}
captureVariants:
  - {"id": "edge", "label": "No content inset", "code": ".contentMargins(.horizontal, 0, for: .scrollContent)", "versions": [18, 26, 27]}
  - {"id": "inset", "label": "32 pt content inset", "code": ".contentMargins(.horizontal, 32, for: .scrollContent)", "versions": [18, 26, 27]}
  - {"id": "guide", "label": "Use the Duo’s container margins", "code": "column.contentMargins(for: .container, edges: .horizontal)", "versions": [27], "devices": ["duo"]}
category: "Scroll edges"
family: "Margins"
order: 705
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ScrollContentMarginsDemo.swift"
view: "ScrollContentMarginsDemo"
captureNavigation: true
captureStyle: "screen"
apis: ["contentMargins", "ContentMarginPlacement"]
tags: ["readable width", "scroll indicators", "full bleed"]
---

# Content and indicator margins

Watch the left and right edges of the orange panel. Changing the scroll-content margin from 0 to 32 points narrows the reading column without changing the indicator setting. On the closed iPhone Duo, the container guide brings the left edge in line with “Journal” while the right edge stays beside the vertical bar.

## SwiftUI

```swift
import SwiftUI

struct ReadingColumn: View {
    let inset: CGFloat // Try 0, then 32.
    var body: some View {
        ScrollView {
            RoundedRectangle(cornerRadius: 24)
                .fill(.orange.gradient)
                .frame(height: 220)
        }
        .contentMargins(.horizontal, inset, for: .scrollContent)
        .contentMargins(.trailing, 2, for: .scrollIndicators)
    }
}
```

## Usage guide

### Align the column with the Duo toolbar

On iOS 27.1 or later, leave the explicit horizontal scroll-content inset at zero. Apply the container guide to the column inside the scroll view:

```swift
ScrollView {
    column.contentMargins(for: .container, edges: .horizontal)
}
.contentMargins(.horizontal, 0, for: .scrollContent)
```

The third Duo capture uses this configuration. Keep the same toolbar and posture when comparing it with the zero-inset capture.

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792762918.741.png)

### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766533.956.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766279.149.png)

### iPhone 18 Pro · iOS 27.0

No content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-edge-1794865379.341.png)

### iPhone 18 Pro · iOS 27.0

32 pt content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-inset-1794865399.949.png)

### iPhone Duo · iOS 27.1

No content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-edge-1794865683.713.png)

### iPhone Duo · iOS 27.1

Use the Duo’s container margins. light appearance; Large text; en_US.

![Content and indicator margins on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-guide-1794865695.565.png)

### iPhone Duo · iOS 27.1

32 pt content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-inset-1794865712.513.png)

### iPhone 17 Pro · iOS 26.5

No content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-edge-1794866019.55.png)

### iPhone 17 Pro · iOS 26.5

32 pt content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-inset-1794866059.657.png)

### iPhone 16 Pro · iOS 18.2

No content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-atlas-swift-configurations-18-2-edge-1794866009.254.png)

### iPhone 16 Pro · iOS 18.2

32 pt content inset. light appearance; Large text; en_US.

![Content and indicator margins on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-atlas-swift-configurations-18-2-inset-1794866042.73.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ScrollContentMarginsDemo.swift).

## Reference

[Apple: contentMargins](https://developer.apple.com/documentation/swiftui/view/contentmargins(_:_:for:)).
