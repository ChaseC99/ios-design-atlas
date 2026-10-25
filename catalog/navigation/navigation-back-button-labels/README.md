---
id: "navigation-back-button-labels"
title: "Navigation back-button labels"
summary: "The preceding screen chooses whether the native back button shows its title, a generic label, or just the chevron."
category: "Navigation"
family: "Bars"
order: 309
kind: "native"
demoMinIOS: "18.0"
swiftFile: "NavigationBackButtonsDemo.swift"
view: "NavigationBackButtonsDemo"
apis: ["backButtonDisplayMode", "backButtonTitle", "UINavigationController"]
tags: ["back", "title", "uikit"]
captureNavigation: false
ownsNavigation: true
captureAction: "tap"
---

# Navigation back-button labels

The preceding screen chooses whether the native back button shows its title, a generic label, or just the chevron.

## SwiftUI

```swift
import UIKit

func openBook(from library: UIViewController, book: UIViewController) {
    // Set these on the screen you are leaving.
    library.navigationItem.backButtonDisplayMode = .default
    library.navigationItem.backButtonTitle = "Reading"
    library.navigationController?.pushViewController(book, animated: true)
    // Try .generic for “Back” or .minimal for a chevron alone.
}
```

The default button displays “Library” in the iOS 18.5 capture and a chevron in the iOS 26.5 and 27.0 captures. All three use the same SDK 27.1 build.

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Navigation back-button labels on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792902652.225.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Navigation back-button labels on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792902689.965.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Navigation back-button labels on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792902916.564.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](NavigationBackButtonsDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/uikit/uinavigationitem/backbuttondisplaymode-swift.property).
