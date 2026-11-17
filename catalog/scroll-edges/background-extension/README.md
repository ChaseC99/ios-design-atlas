---
id: "background-extension"
title: "Background extension"
summary: "Extend a hero\u2019s colors beneath neighboring interface elements."
category: "Scroll edges"
family: "Backgrounds"
order: 708
kind: "native"
demoMinIOS: "26.0"
swiftFile: "BackgroundExtensionDemo.swift"
view: "BackgroundExtensionDemo"
captureNavigation: false
ownsNavigation: true
captureStyle: "screen"
apis: ["backgroundExtensionEffect", "NavigationSplitView"]
tags: ["sidebar", "hero", "immersive"]
featuredOS: [27]
featuredDevices: [ipad]
captureVariants:
  - {id: duo-closed, label: "Closed iPhone Duo", devices: [duo], versions: [27]}
  - {"id": "enabled", "label": "Background extension \u00b7 enabled", "code": ".backgroundExtensionEffect(isEnabled: true)", "devices": ["ipad"]}
  - {"id": "disabled", "label": "Background extension \u00b7 disabled", "code": ".backgroundExtensionEffect(isEnabled: false)", "devices": ["ipad"]}
---

# Background extension

Background extension mirrors and blurs the edges of a view into available safe areas, including space beneath a split-view sidebar.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct ExtendedHero: View {
    var body: some View {
        NavigationSplitView {
            List { Text("Coast"); Text("Forest") }
        } detail: {
            LinearGradient(colors: [.indigo, .teal],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .backgroundExtensionEffect()
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Background extension on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792762654.256.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Background extension on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765353.98.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Original artwork visibly extends behind the sidebar. This is the first inspected regular-width evidence for the sidebar background extension.. light appearance; Large text; en_US.

![Background extension on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-default-1792768495.346.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad; Coast selected; colored hero visibly extends as a blurred reflection beneath the Places sidebar.. light appearance; large text; en_US.

![Background extension on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989125497.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad; Coast selected; background extension disabled and Places sidebar remains neutral instead of reflecting the colored hero.. light appearance; large text; en_US.

![Background extension on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989166933.png)

### iPhone Duo · iOS 27.1

Closed iPhone Duo. light appearance; Large text; en_US.

![Background extension on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-duo-closed-1794865790.084.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](BackgroundExtensionDemo.swift).

## Reference

[Apple: backgroundExtensionEffect](https://developer.apple.com/documentation/swiftui/view/backgroundextensioneffect()).
