---
id: "three-column-navigation"
title: "Three-column navigation"
summary: "A three-column split view separates collections, items, and the selected detail."
category: "Tabs"
family: "Split views"
order: 408
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ThreeColumnNavigationDemo.swift"
view: "ThreeColumnNavigationDemo"
captureNavigation: false
ownsNavigation: true
apis: ["NavigationSplitView", "navigationSplitViewColumnWidth", "navigationSplitViewStyle"]
tags: ["three columns", "sidebar", "content", "detail"]
featuredOS: [27]
featuredDevices: [ipad]
captureVariants:
  - {id: duo-closed, label: "Closed iPhone Duo", devices: [duo], versions: [27]}
  - {"id": "all-columns", "label": "Three columns", "code": "visibility = .all", "devices": ["ipad"]}
  - {"id": "double-column", "label": "Content and detail", "code": "visibility = .doubleColumn", "devices": ["ipad"]}
  - {"id": "detail-only", "label": "Detail only", "code": "visibility = .detailOnly", "devices": ["ipad"]}
---

# Three-column navigation

A three-column split view separates collections, items, and the selected detail.

Compare column visibility at the same landscape iPad size with the same note selected. Narrow layouts adapt these columns into a navigation stack.

## SwiftUI

```swift
import SwiftUI

struct ThreeColumnLibrary: View {
    @State private var folder: String?
    @State private var note: String?

    var body: some View {
        NavigationSplitView {
            List(["Personal", "Work"], id: \.self, selection: $folder) {
                NavigationLink($0, value: $0)
            }
        } content: {
            if let folder {
                List(["\(folder) notes", "Ideas"], id: \.self, selection: $note) {
                    NavigationLink($0, value: $0)
                }
            }
        } detail: {
            Text(note ?? "Choose a note")
        }
        .onChange(of: folder) { _, _ in note = nil }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Three-column navigation on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792763113.932.png)

### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Three-column navigation on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766915.016.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Three-column navigation on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766644.29.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Valid portrait adaptation showing content list and intentional empty detail. Sidebar is collapsed; does not establish three simultaneously visible columns.. light appearance; Large text; en_US.

![Three-column navigation on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-default-1792768623.634.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad at 1210 by 834 points; Notes sidebar, Field notes content list and Quiet corners detail all visible together with the same note selected.. light appearance; large text; en_US.

![Three-column navigation on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989225871.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad with Field notes content column and selected Quiet corners detail visible; the Notes sidebar is hidden. light appearance; large text; en_US.

![Three-column navigation on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989368434.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad displaying only the selected Quiet corners detail; both Notes sidebar and Field notes content column are hidden. light appearance; large text; en_US.

![Three-column navigation on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989401735.png)

### iPhone Duo · iOS 27.1

Closed iPhone Duo. light appearance; Large text; en_US.

![Three-column navigation on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-duo-closed-1794865819.098.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ThreeColumnNavigationDemo.swift).

## Reference

[Apple: NavigationSplitView](https://developer.apple.com/documentation/swiftui/navigationsplitview).
