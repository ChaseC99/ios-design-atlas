---
id: "grid-column-sizing"
title: "Grid column sizing"
summary: "Fixed, flexible, and adaptive columns control how a grid uses the available width."
category: "Grids"
family: "Grids"
order: 1001
kind: "native"
demoMinIOS: "18.0"
swiftFile: "GridColumnSizingDemo.swift"
view: "GridColumnSizingDemo"
captureNavigation: true
ownsNavigation: false
apis: ["LazyVGrid", "GridItem", "ContentUnavailableView"]
tags: ["fixed", "flexible", "adaptive", "empty", "partial"]
featuredOS: [27]
captureVariants:
  - id: "fixed"
    label: "Fixed · 340 pt container"
    code: "Array(repeating: GridItem(.fixed(90), spacing: 14), count: 3)"
  - id: "flexible"
    label: "Flexible · 340 pt container"
    code: "Array(repeating: GridItem(.flexible(), spacing: 14), count: 2)"
  - id: "adaptive-wide"
    label: "Adaptive · 340 pt container"
    code: "[GridItem(.adaptive(minimum: 100), spacing: 14)]"
  - id: "adaptive-narrow"
    label: "Adaptive · 240 pt container"
    code: "[GridItem(.adaptive(minimum: 100), spacing: 14)]"
---

# Grid column sizing

Fixed, flexible, and adaptive columns control how a grid uses the available width.

## SwiftUI

```swift
import SwiftUI

struct AdaptiveArtwork: View {
    private let columns = [GridItem(.adaptive(minimum: 100), spacing: 16)]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(0..<12) { index in
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.teal.opacity(0.1))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay {
                            Image(systemName: "leaf").font(.largeTitle)
                        }
                        .accessibilityLabel("Artwork \(index + 1)")
                }
            }
            .padding()
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Grid column sizing on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792769086.724.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Grid column sizing on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771522.767.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Grid column sizing on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792771595.065.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](GridColumnSizingDemo.swift).

## Reference

[Apple: LazyVGrid](https://developer.apple.com/documentation/swiftui/lazyvgrid).
