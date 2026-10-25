---
id: "localized-text-expansion"
title: "Text expansion"
summary: "Flexible rows and multiline buttons leave room for translated labels to become longer."
category: "Localization"
family: "Language"
order: 2102
kind: "native"
demoMinIOS: "18.0"
swiftFile: "LocalizedTextExpansionDemo.swift"
view: "LocalizedTextExpansionDemo"
captureNavigation: true
ownsNavigation: false
captureEnvironmentNotes: "Capture uses hand-authored German fixture strings with a local de locale override. English and Finnish fixtures are selectable. These are layout fixtures, not a production translation catalog."
apis: ["fixedSize", "ViewThatFits", "Toggle", "lineLimit"]
tags: ["German", "Finnish", "long labels", "expansion"]
featuredOS: [27]
captureVariants:
  - id: "english"
    label: "English · local translation fixture"
    code: ".fixedSize(horizontal: false, vertical: true)\n.environment(\\.locale, Locale(identifier: \"en\"))"
  - id: "german"
    label: "German · local translation fixture"
    code: ".fixedSize(horizontal: false, vertical: true)\n.environment(\\.locale, Locale(identifier: \"de\"))"
  - id: "finnish"
    label: "Finnish · local translation fixture"
    code: ".fixedSize(horizontal: false, vertical: true)\n.environment(\\.locale, Locale(identifier: \"fi\"))"
---

# Text expansion

Flexible rows and multiline buttons leave room for translated labels to become longer.

## SwiftUI

```swift
import SwiftUI

struct ExpandingLabels: View {
    @State private var enabled = true

    var body: some View {
        Form {
            Toggle(isOn: $enabled) {
                Text("Wöchentliche Zusammenfassung")
                    .fixedSize(horizontal: false, vertical: true)
            }
            Button("Änderungen speichern") { }
                .buttonStyle(.borderedProminent)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Text expansion on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766102.2.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Text expansion on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765901.995.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Text expansion on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768107.41.png)
<!-- captures:end -->

## Locale notes

Capture uses hand-authored German fixture strings with a local de locale override. English and Finnish fixtures are selectable. These are layout fixtures, not a production translation catalog.

## Full example

[Open the complete runnable example](LocalizedTextExpansionDemo.swift).

## Reference

[Apple: fixedSize](https://developer.apple.com/documentation/swiftui/view/fixedsize(horizontal:vertical:)).
