---
id: "widget-configuration"
title: "Widget configuration"
summary: "Configurable widgets let each instance choose its own content using a system-provided editor."
category: "System surfaces"
family: "Widgets and activities"
order: 3203
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ConfigurableWidgetDemo.swift"
view: "ConfigurableWidgetDemo"
apis: ["AppIntentConfiguration", "WidgetConfigurationIntent", "AppIntentTimelineProvider"]
tags: ["widgetkit", "system", "outside-app"]
captureNavigation: true
captureManual: true
captureManualReason: "Install A place to pause on the Home Screen, then open Edit Widget. Record both the configuration sheet and its resulting widget. The app preview keeps independent temporary state."
---

# Widget configuration

Configurable widgets let each instance choose its own content using a system-provided editor.

## SwiftUI

```swift
import SwiftUI
import WidgetKit

// Configuration intent and timeline provider are defined in the full example.
struct DestinationWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(
            kind: "Destination",
            intent: AtlasDestinationConfiguration.self,
            provider: AtlasDestinationProvider()
        ) { entry in
            VStack(alignment: .leading) {
                Text(entry.destination.title).font(.headline)
                if entry.showCaption { Text("A place to pause.") }
            }
            .containerBackground(.background, for: .widget)
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

Native Edit Widget sheet; Harbor destination and caption enabled. light appearance; large text; en_US.

![Widget configuration on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-system-1792901989135.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ConfigurableWidgetDemo.swift). The canonical file is compiled by both Atlas and its widget extension. `ATLAS_WIDGET_EXTENSION` selects the extension implementation.

The extension owns the sample state. Sharing data with the app would require a shared store, such as an App Group; this example keeps its app preview independent.

Install A place to pause on the Home Screen, then open Edit Widget. Record both the configuration sheet and its resulting widget. The app preview keeps independent temporary state.

## Reference

[Apple documentation](https://developer.apple.com/documentation/widgetkit/making-a-configurable-widget).
