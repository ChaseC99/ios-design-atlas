---
id: "live-activities"
title: "Live Activities and Dynamic Island"
summary: "Live Activities keep a time-sensitive task visible on the Lock Screen and in the Dynamic Island."
category: "System surfaces"
family: "Widgets and activities"
order: 3204
kind: "native"
demoMinIOS: "18.0"
swiftFile: "LiveActivityDemo.swift"
view: "LiveActivityDemo"
apis: ["Activity", "ActivityConfiguration", "DynamicIsland", "ActivityContent"]
tags: ["widgetkit", "system", "outside-app"]
captureNavigation: true
captureManual: true
captureManualReason: "Record the real Lock Screen and Dynamic Island after starting the local sample. Capture the active, stale, and ended states separately; the app controller is not a system-surface capture."
---

# Live Activities and Dynamic Island

Live Activities keep a time-sensitive task visible on the Lock Screen and in the Dynamic Island.

## SwiftUI

```swift
import ActivityKit

struct Journey: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var stopsRemaining: Int
    }
    let destination: String
}

// Call from the foreground app after the person starts a journey.
func startJourney() throws -> Activity<Journey> {
    try Activity.request(
        attributes: Journey(destination: "Harbor Station"),
        content: ActivityContent(
            state: Journey.ContentState(stopsRemaining: 3),
            staleDate: .now.addingTimeInterval(900)
        ),
        pushType: nil
    )
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

Active Lock Screen Live Activity; Harbor Station with three stops remaining. light appearance; large text; en_US.

![Live Activities on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-system-1792902367480.png)

### iPhone 18 Pro · iOS 27.0

Stale Lock Screen Live Activity; waiting for an update. light appearance; large text; en_US.

![Live Activities on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-system-1792902431736.png)

### iPhone 18 Pro · iOS 27.0

Ended Lock Screen Live Activity; final arrival state retained. light appearance; large text; en_US.

![Live Activities on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-system-1792902487433.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](LiveActivityDemo.swift). The canonical file is compiled by both Atlas and its widget extension. `ATLAS_WIDGET_EXTENSION` selects the extension implementation.

Enable `NSSupportsLiveActivities` in the app target and compile the attributes in both targets. Add `AtlasJourneyLiveActivity` to the widget bundle. The example includes compact leading/trailing, minimal, expanded, and Lock Screen layouts. The system chooses which presentation appears. Ending with the default dismissal policy can leave a final card on the Lock Screen; Remove sample activity dismisses it immediately.

Record the real Lock Screen and Dynamic Island after starting the local sample. Capture the active, stale, and ended states separately; the app controller is not a system-surface capture.

## Reference

[Apple documentation](https://developer.apple.com/documentation/activitykit/displaying-live-data-with-live-activities).
