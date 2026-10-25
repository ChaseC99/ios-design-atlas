---
id: "status-bar-scroll-to-top"
title: "Status bar scroll to top"
summary: "A status bar tap returns the eligible scroll view to its top edge."
category: "Scrolling"
family: "System gestures"
order: 609
kind: "native"
demoMinIOS: "18.0"
swiftFile: "StatusBarScrollDemo.swift"
view: "StatusBarScrollDemo"
captureNavigation: true
captureManual: true
captureManualReason: "Use the normal app so the status bar remains visible; position both lists halfway down and tap the system status bar."
apis: ["UIScrollView.scrollsToTop", "UITableView", "UIViewControllerRepresentable"]
tags: ["status bar", "scroll to top", "UIKit", "multiple scroll views"]
---

# Status bar scroll to top

A status bar tap returns the eligible scroll view to its top edge. On iPhone, if more than one visible scroll view enables `scrollsToTop`, none scrolls to the top.

## SwiftUI

```swift
import UIKit

// Configure the underlying UIKit scroll views.
leftTableView.scrollsToTop = true
rightTableView.scrollsToTop = false
```

## Captures

<!-- captures:start -->
<!-- captures:end -->

## Full example

[Open the complete runnable example](StatusBarScrollDemo.swift).

## Reference

[Apple: scrollsToTop](https://developer.apple.com/documentation/uikit/uiscrollview/scrollstotop).
