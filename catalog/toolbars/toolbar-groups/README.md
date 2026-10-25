---
id: "toolbar-groups"
title: "Toolbar groups and backgrounds"
summary: "Separate related actions with a native toolbar spacer."
category: "Toolbars"
family: "Grouping"
order: 502
kind: "native"
demoMinIOS: "26.0"
swiftFile: "ToolbarGroupsDemo.swift"
view: "ToolbarGroupsDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["ToolbarSpacer", "sharedBackgroundVisibility"]
tags: ["glass", "spacing", "shared backgrounds"]
featuredOS: [27]
captureVariants:
  - {"id": "separated", "label": "Separate groups", "code": "ToolbarSpacer(.fixed, placement: .bottomBar)"}
  - {"id": "joined", "label": "One shared group", "code": "ToolbarItemGroup(placement: .bottomBar) { ... }"}
  - {"id": "background-hidden", "label": "Size group background · hidden", "code": ".sharedBackgroundVisibility(.hidden)"}
---

# Toolbar groups and backgrounds

Toolbar spacers separate groups of actions, and shared background visibility controls whether an item participates in the system’s grouped surface.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct GroupedActions: View {
    var body: some View {
        Text("Notebook").toolbar {
            ToolbarItemGroup(placement: .bottomBar) {
                Button("Undo", systemImage: "arrow.uturn.backward") { }
                Button("Redo", systemImage: "arrow.uturn.forward") { }
            }
            ToolbarSpacer(.fixed, placement: .bottomBar)
            ToolbarItem(placement: .bottomBar) {
                Button("Add", systemImage: "plus") { }
            }.sharedBackgroundVisibility(.hidden)
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766665.483.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768816.58.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ToolbarGroupsDemo.swift).

## Reference

[Apple: ToolbarSpacer](https://developer.apple.com/documentation/swiftui/toolbarspacer).
