---
id: "app-shortcuts"
title: "App Shortcuts and parameters"
summary: "App Shortcuts expose named actions, parameters, and results in Shortcuts, Siri, and other system entry points."
category: "System surfaces"
family: "System integrations"
order: 3207
kind: "native"
demoMinIOS: "18.0"
swiftFile: "AppShortcutsDemo.swift"
view: "AppShortcutsDemo"
apis: ["AppIntent", "AppShortcutsProvider", "ShortcutsLink", "SiriTipView"]
tags: ["shortcuts", "siri", "parameters"]
captureNavigation: true
captureManual: true
captureManualReason: "Capture the native Shortcuts action, Mood parameter selection, and result on a simulator with Shortcuts installed."
---

# App Shortcuts and parameters

App Shortcuts expose named actions, parameters, and results in Shortcuts, Siri, and other system entry points.

## SwiftUI

```swift
import AppIntents

struct ReadingBreak: AppIntent {
    static let title: LocalizedStringResource = "Suggest a reading break"
    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        .result(value: "Read one short chapter.")
    }
}

struct ReadingShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(intent: ReadingBreak(), phrases: [
            "Suggest a reading break with \(.applicationName)"
        ], shortTitle: "Reading break", systemImageName: "book.closed")
    }
}
```

## Captures

<!-- captures:start -->
Captures coming soon.
<!-- captures:end -->

## Full example

[Open the complete runnable example](AppShortcutsDemo.swift).

The full example adds a Mood parameter, a spoken dialog, a Shortcuts link, and a Siri tip. Its suggestions are local text. Siri availability depends on device, language, and system settings.

## Reference

[Apple documentation](https://developer.apple.com/documentation/appintents/app-shortcuts).
