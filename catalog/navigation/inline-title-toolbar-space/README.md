---
id: "inline-title-toolbar-space"
title: "What moves an inline navigation title?"
summary: "Add one trailing button and watch how much space remains for the title."
oneChange: true
category: "Navigation"
family: "Navigation titles"
order: 310
kind: "native"
demoMinIOS: "18.0"
swiftFile: "InlineTitleToolbarSpaceDemo.swift"
view: "InlineTitleToolbarSpaceDemo"
apis: ["ToolbarItemGroup","navigationBarTitleDisplayMode"]
tags: ["title moves left","leading","center","crowded toolbar"]
captureNavigation: true
captureStyle: "screen"
captureFocus: {"x":0,"y":0.045,"width":1,"height":0.11}
captureVariants:
  - {"id": "two", "label": "Two actions", "code": "Search · Share", "versions": [18, 26, 27]}
  - {"id": "three", "label": "Three actions", "code": "Search · Share · Add", "versions": [18, 26, 27]}
---

# What moves an inline navigation title?

Watch “Notebook” as a third button appears. On the captured iOS 26 and 27 phones, the title starts centered beside Search and Share, then shifts to the leading edge when Add joins them. On the iPhone 16 Pro running iOS 18.2, it stays near the center even with all three buttons. Toggle Add in the demo to try it at your device width.

## SwiftUI

```swift
import SwiftUI

struct NotebookBar: View {
    @State private var showAdd = false
    var body: some View {
        NavigationStack {
            Toggle("Show Add", isOn: $showAdd)
                .navigationTitle("Notebook")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Button("Search", systemImage: "magnifyingglass") {}
                        Button("Share", systemImage: "square.and.arrow.up") {}
                        if showAdd { Button("Add", systemImage: "plus") {} }
                    }
                }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

Three actions. light appearance; Large text; en_US.

![What moves an inline navigation title? on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-three-1794862173.698.png)

### iPhone 18 Pro · iOS 27.0

Two actions. light appearance; Large text; en_US.

![What moves an inline navigation title? on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-two-1794862183.479.png)

### iPhone 17 Pro · iOS 26.5

Three actions. light appearance; Large text; en_US.

![What moves an inline navigation title? on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-three-1794862977.058.png)

### iPhone 17 Pro · iOS 26.5

Two actions. light appearance; Large text; en_US.

![What moves an inline navigation title? on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-two-1794862986.507.png)

### iPhone 16 Pro · iOS 18.2

Three trailing toolbar actions. light appearance; large text; en_US.

![What moves an inline navigation title? on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-iphone-16-pro-system-1794864290409.png)

### iPhone 16 Pro · iOS 18.2

Two trailing toolbar actions. light appearance; large text; en_US.

![What moves an inline navigation title? on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-iphone-16-pro-system-1794864359906.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](InlineTitleToolbarSpaceDemo.swift).
