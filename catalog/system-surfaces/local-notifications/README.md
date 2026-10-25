---
id: "local-notifications"
title: "Local notifications and actions"
summary: "Local notifications can show an attachment and offer actions without opening the app."
category: "System surfaces"
family: "System integrations"
order: 3206
kind: "native"
demoMinIOS: "18.0"
swiftFile: "LocalNotificationsDemo.swift"
view: "LocalNotificationsDemo"
apis: ["UNUserNotificationCenter", "UNNotificationCategory", "UNNotificationAttachment"]
tags: ["notifications", "actions", "attachments"]
captureNavigation: true
captureManual: true
captureManualReason: "Capture the delivered system notification and its expanded attachment/actions, not only the app controls."
---

# Local notifications and actions

Local notifications can show an attachment and offer actions without opening the app.

## SwiftUI

```swift
import UserNotifications

func scheduleReadingReminder() async throws {
    let center = UNUserNotificationCenter.current()
    guard try await center.requestAuthorization(options: [.alert]) else { return }
    let content = UNMutableNotificationContent()
    content.title = "A moment to read"
    content.body = "Your saved story is ready when you are."
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
    try await center.add(UNNotificationRequest(
        identifier: "reading-sample", content: content, trigger: trigger
    ))
}
```

## Captures

<!-- captures:start -->
Captures coming soon.
<!-- captures:end -->

## Full example

[Open the complete runnable example](LocalNotificationsDemo.swift).

The app installs its notification delegate at launch. The full example registers two actions, generates a local illustrated attachment, and handles both foreground delivery and action responses. Permission is requested only after Schedule is tapped.

## Reference

[Apple documentation](https://developer.apple.com/documentation/usernotifications/scheduling-a-notification-locally-from-your-app).
