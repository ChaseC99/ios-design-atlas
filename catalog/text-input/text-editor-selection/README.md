---
id: "text-editor-selection"
title: "Text editing and selection"
summary: "A text editor provides native selection handles and editing menus for longer passages."
category: "Text input"
family: "Editors"
order: 1304
kind: "native"
demoMinIOS: "18.0"
swiftFile: "TextEditorSelectionDemo.swift"
view: "TextEditorSelectionDemo"
captureNavigation: true
ownsNavigation: false
captureKeyboard: true
apis: ["TextEditor", "TextSelection", "FocusState"]
tags: ["selection", "editing menus", "plain text", "paste", "dictation"]
---

# Text editing and selection

A text editor provides native selection handles and editing menus for longer passages.

## SwiftUI

```swift
import SwiftUI

struct SelectableEditor: View {
    @State private var text = "A little room to wander."
    @State private var selection: TextSelection?

    var body: some View {
        VStack {
            TextEditor(text: $text, selection: $selection)
            Button("Select all") {
                selection = TextSelection(range: text.startIndex..<text.endIndex)
            }
        }
        .padding()
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Text editing and selection on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771155.677.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Text editing and selection on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792900572.655.png)

### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Text editing and selection on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792900876.213.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Text editing and selection on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792900991.816.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](TextEditorSelectionDemo.swift).

## Reference

[Apple: TextEditor](https://developer.apple.com/documentation/swiftui/texteditor).
