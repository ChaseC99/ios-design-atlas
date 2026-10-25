---
id: "undo-notice"
title: "An undo notice"
summary: "Confirm an action while keeping its reversal close by."
category: "Custom patterns"
family: "Feedback patterns"
order: 3403
kind: "custom"
demoMinIOS: "18.0"
swiftFile: "UndoNoticeDemo.swift"
view: "UndoNoticeDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["safeAreaInset", "Task", "transition"]
tags: ["custom", "toast", "undo"]
---

# An undo notice

A custom undo notice offers a temporary reversal without blocking the screen. Use an alert when the user must acknowledge a decision before continuing.

## SwiftUI

```swift
import SwiftUI

struct UndoNotice: View {
    @State private var archived = false
    var body: some View {
        VStack {
            if !archived { Button("Archive note") { archived = true } }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) {
            if archived {
                HStack {
                    Text("Note archived")
                    Spacer()
                    Button("Undo") { archived = false }
                }.padding().background(.regularMaterial, in: .rect(cornerRadius: 20)).padding()
            }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![An undo notice on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771221.095.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![An undo notice on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792772049.27.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![An undo notice on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772466.807.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](UndoNoticeDemo.swift).

## Reference

[Apple documentation](https://developer.apple.com/documentation/swiftui/view/safeareainset(edge:alignment:spacing:content:)).
