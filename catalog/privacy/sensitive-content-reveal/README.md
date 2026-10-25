---
id: "sensitive-content-reveal"
title: "Sensitive content and reveal controls"
summary: "Obscure a local value and hide it when the app becomes inactive."
category: "Privacy"
family: "Privacy"
order: 3005
kind: "custom"
demoMinIOS: "18.0"
swiftFile: "SensitiveContentRevealDemo.swift"
view: "SensitiveContentRevealDemo"
apis: ["privacySensitive", "scenePhase", "accessibilityLabel"]
tags: ["obscuring", "reveal", "background", "accessibility", "privacy"]
captureNavigation: true
captureStyle: "screen"
featuredOS: [27]
captureVariants:
  - {"id": "hidden", "label": "Hidden"}
  - {"id": "revealed", "label": "Revealed · sample value"}
  - {"id": "redacted", "label": "Privacy redaction", "code": ".privacySensitive().redacted(reason: .privacy)"}
---

# Sensitive content and reveal controls

Sensitive content can start concealed, reveal through an explicit control, and hide again when the scene becomes inactive. Keep the accessibility representation concealed too. The privacySensitive modifier adds a system privacy hint; it does not prevent screenshots or replace encryption, access control, or secure storage. All values here are clearly marked local fixtures.

## SwiftUI

```swift
import SwiftUI

struct SensitiveRevealRecipe: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var revealed = false
    var body: some View {
        VStack(spacing: 24) {
            Text(revealed ? "SAMPLE 4821" : "•••••• ••••")
                .font(.title.monospaced()).privacySensitive()
                .accessibilityLabel(revealed ? "Sample value, 4821" : "Sample value hidden")
            Button(revealed ? "Hide sample" : "Reveal sample") { revealed.toggle() }
        }.padding()
        .onChange(of: scenePhase) { _, phase in if phase != .active { revealed = false } }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Sensitive content and reveal controls on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771004.291.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Sensitive content and reveal controls on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771887.75.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Sensitive content and reveal controls on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772142.45.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SensitiveContentRevealDemo.swift).

## Reference

[Apple: privacySensitive](https://developer.apple.com/documentation/swiftui/view/privacysensitive(_:)).
