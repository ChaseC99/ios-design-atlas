---
id: "control-center-controls"
title: "Control Center controls"
summary: "A ControlWidget exposes a small action or toggle in system surfaces such as Control Center."
category: "System surfaces"
family: "Widgets and activities"
order: 3205
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ControlCenterDemo.swift"
view: "ControlCenterDemo"
apis: ["ControlWidget", "StaticControlConfiguration", "ControlWidgetToggle", "SetValueIntent"]
tags: ["widgetkit", "system", "outside-app"]
captureNavigation: true
captureManual: true
captureManualReason: "Install Sample lamp from the Control Center gallery. Capture both values and resize the control to compare its system layouts. This extension-local sample has no connection to real devices."
---

# Control Center controls

A ControlWidget exposes a small action or toggle in system surfaces such as Control Center.

## SwiftUI

```swift
import SwiftUI
import WidgetKit

// Provider and SetValueIntent are defined in the full example.
struct LampControl: ControlWidget {
    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: "Lamp", provider: AtlasLampProvider()) { isOn in
            ControlWidgetToggle("Sample lamp", isOn: isOn, action: AtlasSetLampIntent()) { value in
                Label(value ? "On" : "Off", systemImage: "lamp.desk")
            }
        }
        .displayName("Sample lamp")
    }
}
```

## Captures

<!-- captures:start -->
Native system-surface captures are pending. The in-app view is a content preview or controller.
<!-- captures:end -->

## Full example

[Open the complete runnable example](ControlCenterDemo.swift). The canonical file is compiled by both Atlas and its widget extension. `ATLAS_WIDGET_EXTENSION` selects the extension implementation.

The extension owns the sample state. Sharing data with the app would require a shared store, such as an App Group; this example keeps its app preview independent.

Install Sample lamp from the Control Center gallery. Capture both values and resize the control to compare its system layouts. This extension-local sample has no connection to real devices.

## Reference

[Apple documentation](https://developer.apple.com/documentation/widgetkit/creating-controls-to-perform-actions-across-the-system).
