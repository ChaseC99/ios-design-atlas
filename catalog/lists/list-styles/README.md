---
id: "list-styles"
title: "List styles"
summary: "Plain, grouped, and inset-grouped lists organize the same rows in different ways."
category: "Lists"
family: "Structure"
order: 901
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ListStylesDemo.swift"
view: "ListStylesDemo"
captureNavigation: true
ownsNavigation: false
apis: ["List", "listStyle", "Section"]
tags: ["plain", "grouped", "inset grouped", "headers", "footers"]
featuredOS: [27]
captureFocus: {"x": 0, "y": 0.08, "width": 1, "height": 0.75}
captureVariants: [{"id": "plain", "label": "Plain", "code": ".listStyle(.plain)", "versions": [27]}, {"id": "grouped", "label": "Grouped", "code": ".listStyle(.grouped)", "versions": [27]}, {"id": "inset-grouped", "label": "Inset grouped", "code": ".listStyle(.insetGrouped)", "versions": [27]}]
---

# List styles

Plain, grouped, and inset-grouped lists organize the same rows in different ways.

## SwiftUI

```swift
import SwiftUI

struct GroupedCollections: View {
    var body: some View {
        List {
            Section {
                Label("Morning rituals", systemImage: "sun.horizon")
                Label("Small adventures", systemImage: "leaf")
            } header: {
                Text("Pinned")
            } footer: {
                Text("Your favorites, always close by.")
            }
        }
        .listStyle(.insetGrouped)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![List styles on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766090.026.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![List styles on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765888.714.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![List styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768079.867.png)

### iPhone 18 Pro · iOS 27.0

Grouped. light appearance; Large text; en_US.

![List styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-grouped-1792987828.105.png)

### iPhone 18 Pro · iOS 27.0

Inset grouped. light appearance; Large text; en_US.

![List styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-inset-grouped-1792987837.082.png)

### iPhone 18 Pro · iOS 27.0

Plain. light appearance; Large text; en_US.

![List styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-plain-1792987846.446.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ListStylesDemo.swift).

## Reference

[Apple: List](https://developer.apple.com/documentation/swiftui/list).
