---
id: "hosting-configuration-cells"
title: "SwiftUI content in UIKit cells"
summary: "UIHostingConfiguration supplies SwiftUI content while UIKit owns the table and cell lifecycle."
category: "Versions & interop"
family: "Interoperability"
order: 3503
kind: "native"
demoMinIOS: "18.0"
swiftFile: "HostingConfigurationCellsDemo.swift"
view: "HostingConfigurationCellsDemo"
captureNavigation: true
ownsNavigation: false
apis: ["UIHostingConfiguration", "UITableView", "UITableViewDataSource", "UIViewRepresentable"]
tags: ["UIKit", "table cells", "SwiftUI", "hosting configuration", "selection"]
---

# SwiftUI content in UIKit cells

UIHostingConfiguration supplies SwiftUI content while UIKit owns the table and cell lifecycle.

## SwiftUI

```swift
import SwiftUI
import UIKit

@MainActor
func configurePlaceCell(_ cell: UITableViewCell, title: String, saved: Bool) {
    cell.contentConfiguration = UIHostingConfiguration {
        HStack {
            Label(title, systemImage: "tree")
            Spacer()
            Image(systemName: saved ? "bookmark.fill" : "bookmark")
        }.padding(.vertical, 10)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![SwiftUI content in UIKit cells on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792770676.955.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![SwiftUI content in UIKit cells on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771544.671.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![SwiftUI content in UIKit cells on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792771626.272.png)
<!-- captures:end -->

## Example notes

Rows are real UITableView cells with UIHostingConfiguration content. UIKit selection updates a SwiftUI Set; updates reconfigure visible content. The four places are fictional. Dynamic Type and VoiceOver behavior still require manual review.

## Full example

[Open the complete runnable example](HostingConfigurationCellsDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/swiftui/uihostingconfiguration).
