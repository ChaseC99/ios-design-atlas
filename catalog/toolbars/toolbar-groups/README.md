---
id: "toolbar-groups"
title: "Toolbar groups and backgrounds"
summary: "Separate related actions with a native toolbar spacer."
category: "Toolbars"
family: "Grouping"
order: 502
kind: "native"
demoMinIOS: "26.0"
swiftFile: "ToolbarGroupsDemo.swift"
view: "ToolbarGroupsDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["ToolbarSpacer", "ToolbarItemGroup", "sharedBackgroundVisibility"]
tags: ["glass", "spacing", "shared backgrounds", "iPhone Duo"]
featuredOS: [27]
visualExamplesOS: 27
captureVariants:
  - {"id": "separated", "label": "Separate groups", "code": "ToolbarSpacer(.fixed, placement: .bottomBar)"}
  - {"id": "joined", "label": "One shared group", "code": "ToolbarItemGroup(placement: .bottomBar) { ... }"}
  - {"id": "flexible", "label": "Flexible space between pairs", "code": "ToolbarSpacer(.flexible, placement: .bottomBar)"}
  - {"id": "background-hidden", "label": "Size group background · hidden", "code": ".sharedBackgroundVisibility(.hidden)"}
---

# Toolbar groups and backgrounds

Compare the same four Notebook controls across the bottom of iPhone and down the side of iPhone Duo. A fixed toolbar spacer separates formatting from type size. Removing it lets all four controls share one glass background.

## SwiftUI

```swift
import SwiftUI

@available(iOS 26.0, *)
struct NotebookTools: ToolbarContent {
    @Binding var bold: Bool
    @Binding var italic: Bool
    @Binding var size: Double
    var spacing: SpacerSizing? = .fixed
    var showSizeBackground = true

    var body: some ToolbarContent {
        formatting
        if let spacing { ToolbarSpacer(spacing, placement: .bottomBar) }
        typeSize.sharedBackgroundVisibility(showSizeBackground ? .automatic : .hidden)
    }

    private var formatting: some ToolbarContent {
        ToolbarItemGroup(placement: .bottomBar) {
            Toggle("Bold", systemImage: "bold", isOn: $bold)
            Toggle("Italic", systemImage: "italic", isOn: $italic)
        }
    }

    private var typeSize: some ToolbarContent {
        ToolbarItemGroup(placement: .bottomBar) {
            Button("Smaller", systemImage: "textformat.size.smaller") { size = max(20, size - 2) }
            Button("Larger", systemImage: "textformat.size.larger") { size = min(48, size + 2) }
        }
    }
}
```

## Visual examples

In these snippets, `formatting` is the bottom-bar group with Bold and Italic. `typeSize` is the bottom-bar group with Smaller and Larger. Compare the gap between Italic and the smaller A.

### One shared background

Bold, Italic, Smaller, and Larger form one row on iPhone and one column on Duo. The two groups are still separate declarations. Their adjacent controls share the same glass.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![One shared background on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-joined-1794859530.591.png)](captures/ios-27-0-atlas-comparison-studio-27-joined-1794859530.591.png "Crop 0 .875 1 .125") | [![One shared background on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-joined-1794865437.821.png)](captures/ios-27-1-atlas-iphone-duo-joined-1794865437.821.png) |

```swift
var body: some ToolbarContent {
    formatting
    typeSize
}
```

### Two groups with a fixed gap

The gap after Italic divides four controls into two pairs. On Duo the same gap runs vertically.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Two groups with a fixed gap on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-separated-1794859540.4.png)](captures/ios-27-0-atlas-comparison-studio-27-separated-1794859540.4.png "Crop 0 .875 1 .125") | [![Two groups with a fixed gap on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-separated-1794865453.249.png)](captures/ios-27-1-atlas-iphone-duo-separated-1794865453.249.png) |

```swift
var body: some ToolbarContent {
    formatting
    ToolbarSpacer(.fixed, placement: .bottomBar)
    typeSize
}
```

### Flexible space between groups

Compare the positions of the two pairs with the fixed-gap example. Flexible space can expand across the horizontal bar. On Duo it takes zero space along the vertical axis.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Flexible space between groups on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-flexible-1794859520.277.png)](captures/ios-27-0-atlas-comparison-studio-27-flexible-1794859520.277.png "Crop 0 .875 1 .125") | [![Flexible space between groups on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-flexible-1794865423.88.png)](captures/ios-27-1-atlas-iphone-duo-flexible-1794865423.88.png) |

```swift
var body: some ToolbarContent {
    formatting
    ToolbarSpacer(.flexible, placement: .bottomBar)
    typeSize
}
```

### Hide the size controls’ glass

The spacer still separates the pairs. Bold and Italic retain their background. The two A buttons stay visible without the surrounding glass.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Hide the size controls’ glass on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-background-hidden-1794859499.309.png)](captures/ios-27-0-atlas-comparison-studio-27-background-hidden-1794859499.309.png "Crop 0 .875 1 .125") | [![Hide the size controls’ glass on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-background-hidden-1794865408.241.png)](captures/ios-27-1-atlas-iphone-duo-background-hidden-1794865408.241.png) |

```swift
var body: some ToolbarContent {
    formatting
    ToolbarSpacer(.fixed, placement: .bottomBar)
    typeSize.sharedBackgroundVisibility(.hidden)
}
```

## Usage guide

### Read the four arrangements

The Notebook has four controls in the same `.bottomBar` placement. Bold and Italic toggle formatting. Smaller and Larger change the font size. The Swift source declares the first pair in one `ToolbarItemGroup` and the second pair in another. Compare the captures with the same device name to see what changes.

| Arrangement | What to look for |
| --- | --- |
| Separate groups | A fixed toolbar spacer sits between Italic and Smaller. Each pair has its own glass background. |
| One shared group | The spacer is omitted. The two group declarations are still present, but adjacent controls can now share a background. |
| Flexible space | On iPhone the two pairs move to opposite ends of the bar. On Duo they remain near the bottom of the side bar. |
| Size group background hidden | The spacer stays. Only the size group uses `.sharedBackgroundVisibility(.hidden)`. Smaller and Larger remain available, with their shared glass removed. |

In a horizontal toolbar, `.fixed` gives neighboring sets a standard gap and `.flexible` pushes them apart as room permits. Match the spacer’s placement to the items on either side. A spacer with the default `.automatic` placement belongs to a different section from explicitly placed bottom-bar items on iPhone. In Duo’s vertical bar, fixed spacing retains its minimum and flexible spacing collapses to zero. [ToolbarSpacer](https://developer.apple.com/documentation/swiftui/toolbarspacer) · [Duo bar layout](https://developer.apple.com/videos/play/tech-talks/111462/)

### Choose the unit people interact with

- **Independent actions.** Put sibling controls in an unlabeled `ToolbarItemGroup`. People can invoke each one directly, and SwiftUI knows about each item for layout. Use separate `ToolbarItem` declarations when the controls need different placements or individual toolbar modifiers.
- **Commands that can collapse together.** Give the group a `label:` such as Format. SwiftUI wraps the commands in a `ControlGroup` and can use that label for a menu when space is tight. For an always-collapsed choice such as Sort By, put a `Menu` containing a `Picker` in one toolbar item. [Labeled group](https://developer.apple.com/documentation/swiftui/toolbaritemgroup/init%28placement%3Acontent%3Alabel%3A%29) · [Menu example](../toolbar-menus/README.md)
- **One composite control.** Put a view such as a segmented picker in one `ToolbarItem`. The toolbar allocates it one slot. A row built from an `HStack` inside that slot also travels as a unit, including into the space available on Duo.

### Control the background

Apply `.sharedBackgroundVisibility(.hidden)` after the closing brace of the toolbar item or group. This separates its content into its own grouping and suppresses its glass. It suits a readout or artwork that supplies its own appearance. Use `.automatic` for ordinary controls. To hide the bar backdrop or the controls themselves, use the corresponding bar or item visibility API. [Shared background visibility](https://developer.apple.com/documentation/swiftui/toolbarcontent/sharedbackgroundvisibility%28_%3A%29)

The placement guide covers title and status slots, keyboard actions, reading order, overflow priority, and horizontal and vertical bars. [ToolbarItem placement guide](../toolbar-placements/README.md)

## Captures

<!-- captures:start -->
### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766665.483.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768816.58.png)

### iPhone 18 Pro · iOS 27.0

Size group background · hidden. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-background-hidden-1794858299.579.png)

### iPhone 18 Pro · iOS 27.0

One shared group. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-joined-1794858332.288.png)

### iPhone 18 Pro · iOS 27.0

Separate groups. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-separated-1794858343.107.png)

### iPhone 18 Pro · iOS 27.0

Size group background · hidden. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-background-hidden-1794859499.309.png)

### iPhone 18 Pro · iOS 27.0

Flexible space between pairs. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-flexible-1794859520.277.png)

### iPhone 18 Pro · iOS 27.0

One shared group. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-joined-1794859530.591.png)

### iPhone 18 Pro · iOS 27.0

Separate groups. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-separated-1794859540.4.png)

### iPhone Duo · iOS 27.1

Size group background · hidden. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-background-hidden-1794865408.241.png)

### iPhone Duo · iOS 27.1

Flexible space between pairs. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-flexible-1794865423.88.png)

### iPhone Duo · iOS 27.1

One shared group. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-joined-1794865437.821.png)

### iPhone Duo · iOS 27.1

Separate groups. light appearance; Large text; en_US.

![Toolbar groups and backgrounds on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-separated-1794865453.249.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ToolbarGroupsDemo.swift).

## Reference

[Apple: ToolbarSpacer](https://developer.apple.com/documentation/swiftui/toolbarspacer).
