---
id: "sharing-content"
title: "Sharing text, links, and files"
summary: "Offer the system share interface for local content."
category: "Integrations"
family: "Sharing"
order: 2901
kind: "native"
demoMinIOS: "18.0"
swiftFile: "SharingContentDemo.swift"
view: "SharingContentDemo"
apis: ["ShareLink", "SharePreview", "UIGraphicsImageRenderer"]
tags: ["share-sheet", "text", "links", "images", "files"]
captureNavigation: true
captureStyle: "screen"
featuredOS: [27]
captureVariants:
  - {"id": "text", "label": "Share text", "code": "ShareLink(item: note, subject: Text(\"A slower Saturday\"))", "action": "tap", "readyLabel": "Copy"}
  - {"id": "link", "label": "Share a link", "code": "ShareLink(item: URL(string: \"https://developer.apple.com/design/\")!)", "action": "tap", "readyLabel": "Copy"}
  - {"id": "document", "label": "Share a text document", "code": "ShareLink(item: textURL)", "action": "tap", "readyLabel": "Copy"}
  - {"id": "image", "label": "Share an image", "code": "ShareLink(item: imageURL, preview: SharePreview(\"Botanical study\", image: Image(systemName: \"leaf.fill\")))", "action": "tap", "readyLabel": "Copy"}
---

# Sharing text, links, and files

ShareLink presents the system sharing interface for transferable content, with an optional title and preview image. These examples offer a short note, a public link, and locally generated text and image files; nothing is shared until someone chooses a destination and completes its system flow.

## SwiftUI

```swift
import SwiftUI

struct SharingRecipe: View {
    var body: some View {
        VStack(spacing: 24) {
            ShareLink(item: "Meet at the harbor at 9.", subject: Text("Weekend plans")) {
                Label("Share note", systemImage: "square.and.arrow.up")
            }
            ShareLink(item: URL(string: "https://developer.apple.com/design/")!) {
                Label("Share design link", systemImage: "link")
            }
        }.padding()
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Sharing text, links, and files on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771030.309.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Sharing text, links, and files on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771910.852.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Sharing text, links, and files on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772176.362.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SharingContentDemo.swift).

## Reference

[Apple: ShareLink](https://developer.apple.com/documentation/swiftui/sharelink).
