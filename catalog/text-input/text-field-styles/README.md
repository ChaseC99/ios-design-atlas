---
id: "text-field-styles"
title: "Text-field styles and labels"
summary: "Persistent labels remain visible while a person enters text, and field styles establish the editing surface."
category: "Text input"
family: "Fields"
order: 1301
kind: "native"
demoMinIOS: "18.0"
swiftFile: "TextFieldStylesDemo.swift"
view: "TextFieldStylesDemo"
captureNavigation: true
ownsNavigation: false
captureKeyboard: true
apis: ["TextField", "textFieldStyle", "textContentType"]
tags: ["labels", "placeholder", "clear button", "adornments"]
---

# Text-field styles and labels

Persistent labels remain visible while a person enters text, and field styles establish the editing surface.

## SwiftUI

```swift
import SwiftUI

struct LabeledTextField: View {
    @State private var name = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Display name").font(.caption).foregroundStyle(.secondary)
            TextField("Your name", text: $name)
                .textContentType(.name)
                .textFieldStyle(.roundedBorder)
        }
        .padding()
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Text-field styles and labels on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771164.183.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Text-field styles and labels on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771987.642.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Text-field styles and labels on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772372.675.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](TextFieldStylesDemo.swift).

## Reference

[Apple: TextField](https://developer.apple.com/documentation/swiftui/textfield).
