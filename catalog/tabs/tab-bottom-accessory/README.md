---
id: "tab-bottom-accessory"
title: "Tab bottom accessories"
summary: "A bottom accessory keeps a compact task, such as playback, close to the tab bar."
category: "Tabs"
family: "Tab bars"
order: 405
kind: "native"
demoMinIOS: "26.0"
swiftFile: "TabBottomAccessoryDemo.swift"
view: "TabBottomAccessoryDemo"
captureNavigation: false
ownsNavigation: true
apis: ["tabViewBottomAccessory", "tabViewBottomAccessoryPlacement", "tabBarMinimizeBehavior"]
tags: ["mini player", "expanded", "inline", "iOS 26"]
featuredOS: [26, 27]
captureVariants:
  - {"id": "expanded", "label": "Expanded accessory", "code": ".tabViewBottomAccessory { MiniPlayer() }", "versions": [26, 27], "devices": ["iphone"]}
  - {"id": "inline", "label": "Inline accessory after scrolling", "code": "@Environment(\\.tabViewBottomAccessoryPlacement)", "versions": [26, 27], "scroll": true, "devices": ["iphone"]}
---

# Tab bottom accessories

A bottom accessory keeps a compact task, such as playback, close to the tab bar.

On iOS 26 the search tab is a separate circular control; iOS 27 incorporates Search into the tab bar. Scrolling also changes the accessory placement and the amount of player content shown.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct AccessoryTabs: View {
    @State private var playing = false

    var body: some View {
        TabView {
            Tab("Listen", systemImage: "headphones") {
                List(1...30, id: \.self) { Text("Track \($0)") }
            }
            Tab("Library", systemImage: "music.note.list") { Text("Library") }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
        .tabViewBottomAccessory {
            HStack {
                Text("Blue hour").frame(maxWidth: .infinity, alignment: .leading)
                Button(playing ? "Pause" : "Play",
                       systemImage: playing ? "pause.fill" : "play.fill") {
                    playing.toggle()
                }
                .labelStyle(.iconOnly)
            }
            .padding(.horizontal)
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Tab bottom accessories on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766576.17.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Tab bottom accessories on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768736.936.png)

### iPhone 17 Pro · iOS 26.5

Expanded accessory. light appearance; Large text; en_US.

![Tab bottom accessories on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-expanded-1792988175.021.png)

### iPhone 17 Pro · iOS 26.5

Expanded accessory. light appearance; Large text; en_US.

![Tab bottom accessories on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-expanded-1792988498.792.png)

### iPhone 17 Pro · iOS 26.5

Inline accessory after scrolling. light appearance; Large text; en_US.

![Tab bottom accessories on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-inline-1792988511.076.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](TabBottomAccessoryDemo.swift).

## Reference

[Apple: tabViewBottomAccessory](https://developer.apple.com/documentation/swiftui/view/tabviewbottomaccessory(content:)).
