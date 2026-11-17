---
id: "concentric-shapes"
title: "Concentric shapes and elevation"
summary: "Increase the padding inside the same 40-point corner and watch the inner curve tighten."
oneChange: true
captureVariants:
  - {"id": "inset-8", "label": "8 pt inset", "code": ".padding(8)", "versions": [26, 27]}
  - {"id": "inset-28", "label": "28 pt inset", "code": ".padding(28)", "versions": [26, 27]}
captureFocus: {"x": 0, "y": 0.12, "width": 1, "height": 0.33}
category: "Visuals"
family: "Shapes"
order: 1607
kind: "native"
demoMinIOS: "26.0"
swiftFile: "ConcentricShapesDemo.swift"
view: "ConcentricShapesDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["ConcentricRectangle", "containerShape", "strokeBorder"]
tags: ["corners", "border", "shadow", "capsule"]
---

# Concentric shapes and elevation

The white card keeps a 40-point corner and the same outer frame. Look at the upper-left corner of the colored panel: increasing its padding pulls the edge inward and makes its concentric curve tighter. The inner shape has no hard-coded radius.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct NestedCorners: View {
    let inset: CGFloat // Try 8, then 28.
    var body: some View {
        Rectangle().fill(.teal.gradient)
            .clipShape(ConcentricRectangle())
            .padding(inset)
            .frame(height: 210)
            .background(.background, in: RoundedRectangle(cornerRadius: 40))
            .containerShape(RoundedRectangle(cornerRadius: 40))
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765417.736.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792767651.609.png)

### iPhone 18 Pro · iOS 27.0

28 pt inset. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-inset-28-1794865358.362.png)

### iPhone 18 Pro · iOS 27.0

8 pt inset. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-inset-8-1794865368.819.png)

### iPhone Duo · iOS 27.1

28 pt inset. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-inset-28-1794865650.832.png)

### iPhone Duo · iOS 27.1

8 pt inset. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-inset-8-1794865661.695.png)

### iPhone 17 Pro · iOS 26.5

28 pt inset. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-inset-28-1794865986.925.png)

### iPhone 17 Pro · iOS 26.5

8 pt inset. light appearance; Large text; en_US.

![Concentric shapes and elevation on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-inset-8-1794865999.431.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ConcentricShapesDemo.swift).

## Reference

[Apple: ConcentricRectangle](https://developer.apple.com/documentation/swiftui/concentricrectangle).
