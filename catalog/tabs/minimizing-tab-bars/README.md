---
id: "minimizing-tab-bars"
title: "Minimizing tab bars"
summary: "A tab bar can become compact as content scrolls and expand when the user returns."
category: "Tabs"
family: "Tab bars"
order: 404
kind: "native"
demoMinIOS: "26.0"
swiftFile: "MinimizingTabBarsDemo.swift"
view: "MinimizingTabBarsDemo"
captureNavigation: false
ownsNavigation: true
apis: ["tabBarMinimizeBehavior", "TabBarMinimizeBehavior", "TabView"]
tags: ["scroll", "minimize", "iOS 26"]
featuredOS: [26, 27]
captureVariants:
  - {"id": "expanded", "label": "Before scrolling", "code": ".tabBarMinimizeBehavior(.onScrollDown)", "versions": [26, 27], "devices": ["iphone"]}
  - {"id": "minimized", "label": "After scrolling down", "code": ".tabBarMinimizeBehavior(.onScrollDown)", "versions": [26, 27], "scroll": true, "devices": ["iphone"]}
  - {"id": "never-scrolled", "label": "After scrolling \u00b7 never minimize", "code": ".tabBarMinimizeBehavior(.never)", "scroll": true, "devices": ["iphone"]}
---

# Minimizing tab bars

A tab bar can become compact as content scrolls and expand when the user returns.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct MinimizingTabs: View {
    var body: some View {
        TabView {
            Tab("Discover", systemImage: "sparkles") {
                NavigationStack {
                    List(1...50, id: \.self) { Text("Story \($0)") }
                        .navigationTitle("Discover")
                }
            }
            Tab("Saved", systemImage: "bookmark") {
                Text("Saved stories")
            }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Minimizing tab bars on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792762774.122.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Minimizing tab bars on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792765982.412.png)

### iPhone 17 Pro · iOS 26.5

Before scrolling. light appearance; Large text; en_US.

![Minimizing tab bars on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-expanded-1792988101.812.png)

### iPhone 17 Pro · iOS 26.5

After scrolling down. light appearance; Large text; en_US.

![Minimizing tab bars on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-minimized-1792988115.234.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](MinimizingTabBarsDemo.swift).

## Reference

[Apple: tabBarMinimizeBehavior](https://developer.apple.com/documentation/swiftui/view/tabbarminimizebehavior(_:)).
