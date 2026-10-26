---
id: "sheet-detents"
title: "Sheet detents"
summary: "Give a sheet a few useful resting heights."
category: "Sheets"
family: "Sizing"
order: 102
kind: "native"
demoMinIOS: "18.0"
swiftFile: "SheetDetentsDemo.swift"
view: "SheetDetentsDemo"
apis: ["presentationDetents", "PresentationDetent", "CustomPresentationDetent"]
tags: ["medium", "large", "fraction", "height", "selection"]
captureNavigation: false
captureStyle: "screen"
featuredOS: [18, 27]
captureVariants:
  - {"id": "medium", "label": "Medium", "code": ".presentationDetents([.medium, .large])", "versions": [18, 27]}
  - {"id": "fixed", "label": "Fixed \u00b7 280 pt", "code": ".presentationDetents([.height(280), .large])"}
  - {"id": "fraction", "label": "Fraction \u00b7 35%", "code": ".presentationDetents([.fraction(0.35), .large])"}
  - {"id": "large", "label": "Large", "code": "selection = .large"}
  - {"id": "adaptive", "label": "Adaptive \u00b7 standard text", "code": ".presentationDetents([.custom(RouteSummaryDetent.self), .large])"}
  - {"id": "adaptive-accessibility", "label": "Adaptive \u00b7 accessibility text", "code": ".presentationDetents([.custom(RouteSummaryDetent.self), .large])", "textSize": "accessibility3"}
---

# Sheet detents

Detents define the heights at which a sheet can rest. Use medium, large, fixed, fractional, or custom heights, and bind the selected detent when an action should expand or collapse the sheet.

## SwiftUI

```swift
import SwiftUI

struct DetentsRecipe: View {
    @State private var isPresented = false
    @State private var selected: PresentationDetent = .medium

    var body: some View {
        Button("Show route") { isPresented = true }
            .sheet(isPresented: $isPresented) {
                Button("Expand route") { selected = .large }
                    .presentationDetents([.medium, .large], selection: $selected)
                    .presentationDragIndicator(.visible)
            }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Sheet detents on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792762443.034.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Sheet detents on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792762990.983.png)

### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Sheet detents on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766756.367.png)

### iPhone 16 Pro · iOS 18.5

Medium. light appearance; Large text; en_US.

![Sheet detents on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-medium-1792989111.048.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SheetDetentsDemo.swift).

## Reference

[Apple: sheets](https://developer.apple.com/design/human-interface-guidelines/sheets).
