---
id: "toolbar-action-roles"
title: "Toolbar action roles"
summary: "Keep Save in the confirmation slot. Change only its button role."
oneChange: true
captureFocus: {x: 0, y: 0.052, width: 1, height: 0.145}
captureVariants:
  - {"id": "placement", "label": "Placement only", "code": "Button(\"Save\", action: save)", "versions": [18, 26, 27]}
  - {"id": "confirm", "label": "Add the confirm role", "code": "Button(\"Save\", role: .confirm, action: save)", "versions": [26, 27]}
category: "Toolbars"
family: "Actions"
order: 503
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ToolbarActionRolesDemo.swift"
view: "ToolbarActionRolesDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["ToolbarItemPlacement", "ButtonRole"]
tags: ["confirmation", "cancel", "destructive"]
---

# Toolbar action roles

Both sheets put Save in the same confirmation slot and run the same save action. On the captured iOS 26 and 27 Pro phones, Save shares a neutral capsule with the trash button. Adding the confirm role gives Save a separate blue capsule. On the closed Duo, Delete stays in the side bar and Save turns blue beside the title. The confirm role requires iOS 26; iOS 18 shows the placement alone.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct EditToolbar: View {
    let prominent: Bool
    let save: () -> Void
    var body: some View {
        NavigationStack {
            Text("A quiet weekend")
                .navigationTitle("Edit collection")
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save", role: prominent ? .confirm : nil, action: save)
                    }
                }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766657.912.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768807.263.png)

### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771186.07.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-default-1794859481.491.png)

### iPhone 18 Pro · iOS 27.0

Add the confirm role. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-confirm-1794865441.657.png)

### iPhone 18 Pro · iOS 27.0

Placement only. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-placement-1794865458.856.png)

### iPhone Duo · iOS 27.1

Add the confirm role. light appearance; Large text; en_US.

![Toolbar action roles on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-confirm-1794865749.007.png)

### iPhone Duo · iOS 27.1

Placement only. light appearance; Large text; en_US.

![Toolbar action roles on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-placement-1794865760.357.png)

### iPhone 17 Pro · iOS 26.5

Add the confirm role. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-confirm-1794866087.66.png)

### iPhone 17 Pro · iOS 26.5

Placement only. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-atlas-comparison-studio-26-placement-1794866095.644.png)

### iPhone 16 Pro · iOS 18.2

Placement only. light appearance; Large text; en_US.

![Toolbar action roles on iPhone 16 Pro, iOS 18.2](captures/ios-18-2-atlas-swift-configurations-18-2-placement-1794866101.75.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ToolbarActionRolesDemo.swift).

## Reference

[Apple: ToolbarItemPlacement](https://developer.apple.com/documentation/swiftui/toolbaritemplacement).
