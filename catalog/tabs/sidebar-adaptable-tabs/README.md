---
id: "sidebar-adaptable-tabs"
title: "Tabs that become a sidebar"
summary: "A sidebar-adaptable tab view organizes the same sections for compact and wide layouts."
category: "Tabs"
family: "Sidebars"
order: 406
kind: "native"
demoMinIOS: "18.0"
swiftFile: "SidebarAdaptableTabsDemo.swift"
view: "SidebarAdaptableTabsDemo"
captureNavigation: false
ownsNavigation: true
apis: ["sidebarAdaptable", "TabSection", "tabViewCustomization"]
tags: ["iPad", "customization", "sidebar", "sections"]
featuredOS: [27]
featuredDevices: [ipad]
captureVariants:
  - {id: duo-closed, label: "Closed iPhone Duo", devices: [duo], versions: [27]}
  - {"id": "top-tabs", "label": "Top tab bar", "code": ".defaultAdaptableTabBarPlacement(.tabBar)", "devices": ["ipad"]}
  - {"id": "sidebar", "label": "Sidebar", "code": ".defaultAdaptableTabBarPlacement(.sidebar)", "devices": ["ipad"]}
---

# Tabs that become a sidebar

A sidebar-adaptable tab view organizes the same sections for compact and wide layouts.

On a wide iPad, the same tabs can appear in the top bar or a sidebar. This example resets the tab view when the preference changes so the initial placement takes effect.

## SwiftUI

```swift
import SwiftUI

struct AdaptableTabs: View {
    @AppStorage("tabCustomization") private var customization = TabViewCustomization()

    var body: some View {
        TabView {
            Tab("Library", systemImage: "books.vertical") { Text("Library") }
                .customizationID("library")
            TabSection("Collections") {
                Tab("Travel", systemImage: "map") { Text("Travel") }
                    .customizationID("travel")
                Tab("Ideas", systemImage: "lightbulb") { Text("Ideas") }
                    .customizationID("ideas")
            }
        }
        .tabViewStyle(.sidebarAdaptable)
        .tabViewCustomization($customization)
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Tabs that become a sidebar on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792763058.763.png)

### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Tabs that become a sidebar on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766801.738.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Tabs that become a sidebar on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766478.388.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Valid top-tab presentation in portrait; the sidebar is not opened, so this does not establish sidebar appearance/customization.. light appearance; Large text; en_US.

![Tabs that become a sidebar on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-default-1792768614.22.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad with Library selected in the floating top tab bar; Favorites and Collections remain visible alongside Library content. light appearance; large text; en_US.

![Tabs that become a sidebar on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989434890.png)

### iPad Pro 11-inch (M5) · iOS 27.0

Landscape iPad with Library selected in the sidebar; Favorites and expanded Collections containing Travel, Ideas, and Recipes are visible beside Library content. light appearance; large text; en_US.

![Tabs that become a sidebar on iPad Pro 11-inch (M5), iOS 27.0](captures/ios-27-0-ipad-pro-11-inch-m5-system-1792989471987.png)

### iPhone Duo · iOS 27.1

Closed iPhone Duo. light appearance; Large text; en_US.

![Tabs that become a sidebar on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-duo-closed-1794865804.074.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SidebarAdaptableTabsDemo.swift).

## Reference

[Apple: sidebarAdaptable](https://developer.apple.com/documentation/swiftui/sidebaradaptabletabviewstyle).
