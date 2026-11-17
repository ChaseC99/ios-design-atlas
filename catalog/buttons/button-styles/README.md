---
id: "button-styles"
title: "Native button styles"
summary: "Compare emphasis, size, and shape."
category: "Buttons"
family: "Buttons"
order: 1101
kind: "native"
demoMinIOS: "18.0"
swiftFile: "NativeButtonStylesDemo.swift"
view: "NativeButtonStylesDemo"
apis: ["buttonStyle", "controlSize", "buttonBorderShape"]
tags: ["plain", "bordered", "prominent", "size", "shape"]
captureNavigation: true
captureStyle: "screen"
featuredOS: [18, 27]
captureFocus: {"x": 0, "y": 0.04, "width": 1, "height": 0.79}
captureVariants: [{"id": "specimen", "label": "Styles, sizes, and shapes", "versions": [18, 27]}]
---

# Native button styles

Native button styles express emphasis while preserving system interaction and accessibility. Control size and border shape adjust the treatment without replacing the button’s built-in behavior.

## SwiftUI

```swift
import SwiftUI

struct NativeButtonStylesRecipe: View {
    @State private var saved = false
    var body: some View {
        Button(saved ? "Saved" : "Save collection") { saved.toggle() }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .buttonBorderShape(.capsule)
    }
}
```

## Usage guide

### How much padding does a glass button get?

See [the same Save button with a glass style and a glass effect](../glass-button-style-effect/README.md).

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Native button styles on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792765479.935.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Native button styles on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765386.132.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Native button styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792767615.911.png)

### iPhone 18 Pro · iOS 27.0

Styles, sizes, and shapes. light appearance; Large text; en_US.

![Native button styles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-specimen-1792987818.951.png)

### iPhone 16 Pro · iOS 18.5

Styles, sizes, and shapes. light appearance; Large text; en_US.

![Native button styles on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-specimen-1792989096.383.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](NativeButtonStylesDemo.swift).

## Reference

[Apple: buttons](https://developer.apple.com/design/human-interface-guidelines/buttons).
