---
id: "toolbar-overflow"
title: "Toolbar overflow and priority"
summary: "Let the system favor the most important actions when space is tight."
category: "Toolbars"
family: "Adaptation"
order: 507
kind: "native"
demoMinIOS: "27.0"
swiftFile: "ToolbarOverflowDemo.swift"
view: "ToolbarOverflowDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["visibilityPriority", "ToolbarItemVisibilityPriority", "ToolbarOverflowMenu"]
tags: ["overflow", "long labels", "priority"]
featuredOS: [27]
visualExamplesOS: 27
captureVariants:
  - {id: closed, label: Overflow closed, code: ".visibilityPriority(.high)"}
  - {id: open, label: Overflow open, code: "ToolbarOverflowMenu", action: tapSystemButton, actionLabel: More, readyLabel: Reset}
---

# Toolbar overflow and priority

Open More on iPhone and the menu contains Reset and Show caption. Open the same toolbar on Duo and only Reset appears. Compare the closed and open states to see which command moved.

## SwiftUI

```swift
import SwiftUI

@available(iOS 27.0, *)
struct PrioritizedToolbar: View {
    @State private var saved = false
    @State private var copies = 0

    var body: some View {
        NavigationStack {
            Text("Copies: \(copies)").navigationTitle("Study").toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(saved ? "Unsave" : "Save", systemImage: "bookmark") { saved.toggle() }
                }.visibilityPriority(.high)
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Duplicate", systemImage: "plus.square.on.square") { copies += 1 }
                }.visibilityPriority(.low)
                ToolbarOverflowMenu {
                    Button("Reset", systemImage: "arrow.counterclockwise") {
                        saved = false
                        copies = 0
                    }
                }
            }
        }
    }
}
```

## Visual examples

These are two states of the same toolbar. Compare the caption symbol in the closed bar with the names in the open menu.

### What fits in the bar

The bookmark has high visibility priority. The star uses the default priority. Duplicate, Archive, and the display options have low priority. On iPhone the caption toggle has already moved into More. On Duo it is the blue caption symbol immediately above the ellipsis.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![What fits in the bar on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-closed-1794859549.938.png)](captures/ios-27-0-atlas-comparison-studio-27-closed-1794859549.938.png "Crop 0 .035 1 .12") | [![What fits in the bar on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-closed-1794865464.983.png)](captures/ios-27-1-atlas-iphone-duo-closed-1794865464.983.png) |

```swift
ToolbarItem(placement: .topBarTrailing) {
    Button("Save", systemImage: "bookmark") { saved.toggle() }
}
.visibilityPriority(.high)

ToolbarItem(placement: .topBarTrailing) {
    Button("Duplicate", systemImage: "plus.square.on.square") {
        duplicated += 1
    }
}
.visibilityPriority(.low)
```

### Inside the overflow menu

Both captures show the native More menu after a tap. Reset is explicitly assigned to overflow. Show caption also overflows on iPhone. Duo has room to keep its caption button in the side bar, so its open menu contains only Reset.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Inside the overflow menu on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-open-1794859563.396.png)](captures/ios-27-0-atlas-comparison-studio-27-open-1794859563.396.png "Crop .28 .045 .72 .17") | [![Inside the overflow menu on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-open-1794865482.056.png)](captures/ios-27-1-atlas-iphone-duo-open-1794865482.056.png) |

```swift
ToolbarOverflowMenu {
    Button("Reset", systemImage: "arrow.counterclockwise") {
        saved = false
        copies = 0
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Toolbar overflow and priority on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768843.696.png)

### iPhone 18 Pro · iOS 27.0

Overflow closed. light appearance; Large text; en_US.

![Toolbar overflow and priority on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-closed-1794859549.938.png)

### iPhone 18 Pro · iOS 27.0

Overflow open. light appearance; Large text; en_US.

![Toolbar overflow and priority on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-open-1794859563.396.png)

### iPhone Duo · iOS 27.1

Overflow closed. light appearance; Large text; en_US.

![Toolbar overflow and priority on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-closed-1794865464.983.png)

### iPhone Duo · iOS 27.1

Overflow open. light appearance; Large text; en_US.

![Toolbar overflow and priority on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-open-1794865482.056.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ToolbarOverflowDemo.swift).

## Reference

[Apple: visibilityPriority](https://developer.apple.com/documentation/swiftui/toolbaritemvisibilitypriority).
