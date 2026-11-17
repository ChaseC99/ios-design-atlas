---
id: "edit-done-toolbar-axis"
title: "Keep Edit and Done in the same toolbar"
summary: "Compare automatic placement with a horizontal toolbar item on iPhone Duo."
oneChange: true
category: "Toolbars"
family: "Toolbar placement"
order: 509
kind: "native"
demoMinIOS: "27.1"
swiftFile: "EditDoneToolbarAxisDemo.swift"
view: "EditDoneToolbarAxisDemo"
apis: ["axisBehavior","ToolbarItem"]
tags: ["horizontal only","edit done jumps","vertical bar","iPhone Duo"]
captureNavigation: true
captureStyle: "screen"
captureFocus: {"x": 0, "y": 0, "width": 1, "height": 0.31}
captureVariants:
  - {"id": "automatic-edit", "label": "Automatic · Edit", "code": ".axisBehavior(.automatic)"}
  - {"id": "automatic-done", "label": "Automatic · Done", "code": ".axisBehavior(.automatic)", "action": "tapSystemButton", "actionLabel": "Edit", "readyLabel": "Done"}
  - {"id": "horizontal-edit", "label": "Horizontal only · Edit", "code": ".axisBehavior(.horizontalOnly)"}
  - {"id": "horizontal-done", "label": "Horizontal only · Done", "code": ".axisBehavior(.horizontalOnly)", "action": "tapSystemButton", "actionLabel": "Edit", "readyLabel": "Done"}
---

# Keep Edit and Done in the same toolbar

Tap Edit to replace the text button with a Done checkmark. In the automatic configuration on iPhone Duo, Edit starts beside the title and the checkmark moves down to the side bar. With `.axisBehavior(.horizontalOnly)`, the checkmark stays where Edit was. Both pairs use the same display and posture.

## SwiftUI

```swift
import SwiftUI

@available(iOS 27.1, *)
struct EditToolbar: View {
    @State private var editing = false
    var body: some View {
        NavigationStack {
            Text(editing ? "Editing" : "Reading")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        if editing {
                            Button("Done", systemImage: "checkmark") { editing = false }
                        } else {
                            Button("Edit") { editing = true }
                        }
                    }
                    .axisBehavior(.horizontalOnly)
                }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone Duo · iOS 27.1

Automatic · Done. light appearance; Large text; en_US.

![Keep Edit and Done in the same toolbar on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-automatic-done-1794865119.765.png)

### iPhone Duo · iOS 27.1

Automatic · Edit. light appearance; Large text; en_US.

![Keep Edit and Done in the same toolbar on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-automatic-edit-1794865135.878.png)

### iPhone Duo · iOS 27.1

Horizontal only · Done. light appearance; Large text; en_US.

![Keep Edit and Done in the same toolbar on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-horizontal-done-1794865149.9.png)

### iPhone Duo · iOS 27.1

Horizontal only · Edit. light appearance; Large text; en_US.

![Keep Edit and Done in the same toolbar on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-horizontal-edit-1794865166.224.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](EditDoneToolbarAxisDemo.swift).
