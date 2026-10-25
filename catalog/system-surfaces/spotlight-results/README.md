---
id: "spotlight-results"
title: "Spotlight results and deep links"
summary: "Indexed content can appear in system search and reopen the corresponding item inside the app."
category: "System surfaces"
family: "System integrations"
order: 3208
kind: "native"
demoMinIOS: "18.0"
swiftFile: "SpotlightResultsDemo.swift"
view: "SpotlightResultsDemo"
apis: ["CSSearchableItem", "CSSearchableIndex", "onContinueUserActivity"]
tags: ["spotlight", "search", "deep-link"]
captureNavigation: true
captureManual: true
captureManualReason: "Capture actual system search results after indexing, and verify that a result opens its matching story."
---

# Spotlight results and deep links

Indexed content can appear in system search and reopen the corresponding item inside the app.

## SwiftUI

```swift
import CoreSpotlight
import UniformTypeIdentifiers

func indexStory() async throws {
    let attributes = CSSearchableItemAttributeSet(contentType: .text)
    attributes.title = "Harbor mornings"
    attributes.displayName = "Harbor mornings"
    attributes.contentDescription = "A short story about the waterfront."
    let item = CSSearchableItem(uniqueIdentifier: "harbor", domainIdentifier: "stories", attributeSet: attributes)
    try await CSSearchableIndex.default().indexSearchableItems([item])
}
// Handle CSSearchableItemActionType in onContinueUserActivity at the app root.
// CSSearchableItemActivityIdentifier contains the selected item identifier.
```

## Captures

<!-- captures:start -->
Captures coming soon.
<!-- captures:end -->

## Full example

[Open the complete runnable example](SpotlightResultsDemo.swift).

Atlas handles CSSearchableItemActionType at its root and opens the selected sample. The sample indexes only after a tap and can remove its own index. System search controls when and where results appear.

## Reference

[Apple documentation](https://developer.apple.com/documentation/corespotlight/adding-your-app-s-content-to-spotlight-indexes).
