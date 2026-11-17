---
id: "standalone-swipe-actions"
title: "Swipe to archive a standalone card"
summary: "Reveal a native Archive action on a card inside a regular stack."
oneChange: true
category: "Lists"
family: "Swipe actions"
order: 909
kind: "native"
demoMinIOS: "27.0"
swiftFile: "StandaloneSwipeActionsDemo.swift"
view: "StandaloneSwipeActionsDemo"
apis: ["swipeActionsContainer","swipeActions"]
tags: ["swipe outside list","archive card","reveal actions"]
captureNavigation: true
captureStyle: "screen"
captureFocus: {"x": 0, "y": 0.08, "width": 1, "height": 0.22}
captureVariants:
  - {"id": "closed", "label": "Card at rest", "code": ".swipeActionsContainer()", "readyLabel": "Field notes"}
  - {"id": "open", "label": "Swipe left", "code": ".swipeActions(edge: .trailing)", "action": "swipeLeft", "readyLabel": "Archive"}
  - {"id": "archived", "label": "Tap Archive", "action": "swipeLeft", "actionLabel": "Archive", "readyLabel": "Restore card"}
---

# Swipe to archive a standalone card

A stack can host the same trailing swipe action as a list row. Swipe the note to reveal Archive, then tap the action to remove the card. The container enables the gesture and the card declares its own actions.

## SwiftUI

```swift
import SwiftUI

@available(iOS 27.0, *)
struct SwipeCard: View {
    @State private var archived = false
    var body: some View {
        VStack {
            if !archived {
                Text("Field notes").padding()
                    .swipeActions(allowsFullSwipe: false) {
                        Button("Archive") { archived = true }
                    }
            }
        }
        .swipeActionsContainer()
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

Card at rest. light appearance; Large text; en_US.

![Swipe to archive a standalone card on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-closed-1794862271.778.png)

### iPhone 18 Pro · iOS 27.0

Swipe left. light appearance; Large text; en_US.

![Swipe to archive a standalone card on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-open-1794862289.578.png)

### iPhone 18 Pro · iOS 27.0

Tap Archive. light appearance; Large text; en_US.

![Swipe to archive a standalone card on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-archived-1794863435.555.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](StandaloneSwipeActionsDemo.swift).
