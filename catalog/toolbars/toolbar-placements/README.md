---
id: "toolbar-placements"
title: "ToolbarItem placement and ordering"
summary: "Position and group SwiftUI toolbar items on iPhone and iPhone Duo."
category: "Toolbars"
family: "Placement"
order: 501
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ToolbarPlacementsDemo.swift"
view: "ToolbarPlacementsDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["ToolbarItem", "ToolbarItemGroup", "ToolbarItemPlacement"]
tags: ["leading", "trailing", "bottom", "labels", "grouping", "ordering", "overflow", "iPhone Duo"]
featuredOS: [27]
visualExamplesOS: 27
captureVariants:
  - {id: edges, label: Top edges and bottom bar, code: ".topBarLeading · .topBarTrailing · .bottomBar"}
  - {id: principal, label: Collection picker and count, code: ".principal · .status"}
  - {id: actions, label: Navigation and pinned actions, code: ".navigation · .primaryAction · .topBarPinnedTrailing"}
  - {id: inline-heading, label: Inline title and subtitle, code: ".title · .subtitle"}
  - {id: large-heading, label: Large title and subtitle, code: ".largeTitle · .largeSubtitle"}
---

# ToolbarItem placement and ordering

A `ToolbarItem` gives a control a place in the navigation interface. In Light studies, First and Save occupy the top bar on iPhone and stack near the top of the side bar on iPhone Duo. Previous and Next follow the bottom placement on both devices, while the text count stays below the study.

## SwiftUI

```swift
import SwiftUI

struct PlacedActions: View {
    @State private var page = 1
    @State private var savedPages: Set<Int> = []

    var body: some View {
        NavigationStack {
            Text("Study \(page)")
                .navigationTitle("Light studies")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("First", systemImage: "backward.end") { page = 1 }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        let saved = savedPages.contains(page)
                        Button(saved ? "Unsave" : "Save",
                               systemImage: saved ? "bookmark.fill" : "bookmark") {
                            if saved { savedPages.remove(page) }
                            else { savedPages.insert(page) }
                        }
                    }
                    ToolbarItemGroup(placement: .bottomBar) {
                        Button("Previous", systemImage: "chevron.left") { page -= 1 }
                            .disabled(page == 1)
                        Spacer()
                        Text("\(page) of 3")
                        Spacer()
                        Button("Next", systemImage: "chevron.right") { page += 1 }
                            .disabled(page == 3)
                    }
                }
        }
    }
}
```

## Visual examples

Each pair shows the same SwiftUI declarations on two devices. The close-ups link to the full captures.

### Leading, trailing, and bottom

Find First and Save at the two top edges on iPhone and at the upper right on Duo. Previous and Next follow the bottom placement. The text count stays beneath the study on both screens.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Leading, trailing, and bottom on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-edges-1794860224.753.png)](captures/ios-27-0-atlas-comparison-studio-27-edges-1794860224.753.png) | [![Leading, trailing, and bottom on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-edges-1794865515.722.png)](captures/ios-27-1-atlas-iphone-duo-edges-1794865515.722.png) |

```swift
ToolbarItem(placement: .topBarLeading) { firstButton }
ToolbarItem(placement: .topBarTrailing) { saveButton }
ToolbarItemGroup(placement: .bottomBar) {
    Button("Previous", systemImage: "chevron.left") { index -= 1 }
        .disabled(index == 0)
    Spacer()
    Text("\(index + 1) of 3")
    Spacer()
    Button("Next", systemImage: "chevron.right") { index += 1 }
        .disabled(index == 2)
}
```

### Principal picker and status

Blue hour is the collection picker in the principal slot. Study 1 of 3 is read-only text in the status slot. Look at where the two pieces of text land relative to the artwork.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Principal picker and status on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-principal-1794860255.265.png)](captures/ios-27-0-atlas-comparison-studio-27-principal-1794860255.265.png) | [![Principal picker and status on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-principal-1794865550.76.png)](captures/ios-27-1-atlas-iphone-duo-principal-1794865550.76.png) |

```swift
ToolbarItem(placement: .principal) {
    Picker("Collection", selection: $index) {
        ForEach(titles.indices, id: \.self) {
            Text(titles[$0]).tag($0)
        }
    }
    .pickerStyle(.menu)
}
ToolbarItem(placement: .status) {
    Text("Study \(index + 1) of 3")
}
```

### Navigation, primary, and pinned actions

On iPhone, First is at the leading edge and Next sits beside the pinned bookmark. On Duo, the pinned bookmark comes first in the side bar, above First and Next. Pinning requires iOS 27.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Navigation, primary, and pinned actions on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-actions-1794860213.428.png)](captures/ios-27-0-atlas-comparison-studio-27-actions-1794860213.428.png "Crop 0 .035 1 .12") | [![Navigation, primary, and pinned actions on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-actions-1794865495.406.png)](captures/ios-27-1-atlas-iphone-duo-actions-1794865495.406.png) |

```swift
ToolbarItem(placement: .navigation) { firstButton }
ToolbarItem(placement: .primaryAction) {
    Button("Next", systemImage: "forward.end") {
        index = (index + 1) % titles.count
    }
}
ToolbarItem(placement: .topBarPinnedTrailing) { saveButton }
```

### Inline title and subtitle

Field notebook is the title. The volume information occupies a separate subtitle slot. This example uses the inline display mode.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Inline title and subtitle on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-inline-heading-1794860235.182.png)](captures/ios-27-0-atlas-comparison-studio-27-inline-heading-1794860235.182.png "Crop 0 .035 1 .13") | [![Inline title and subtitle on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-inline-heading-1794865527.964.png)](captures/ios-27-1-atlas-iphone-duo-inline-heading-1794865527.964.png) |

```swift
.navigationBarTitleDisplayMode(.inline)
.toolbar {
    ToolbarItem(placement: .title) { Text("Field notebook") }
    ToolbarItem(placement: .subtitle) {
        Text("Light studies · Volume 1")
    }
}
```

### Large title and subtitle

The same two strings now sit in a leading-aligned heading above the scroll view. Give the custom title a large font and request the expanded display mode.

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Large title and subtitle on iPhone 18 Pro](captures/ios-27-0-atlas-comparison-studio-27-large-heading-1794860244.726.png)](captures/ios-27-0-atlas-comparison-studio-27-large-heading-1794860244.726.png "Crop 0 .065 1 .17") | [![Large title and subtitle on iPhone Duo](captures/ios-27-1-atlas-iphone-duo-large-heading-1794865539.734.png)](captures/ios-27-1-atlas-iphone-duo-large-heading-1794865539.734.png) |

```swift
.navigationSubtitle("Volume 1")
.navigationBarTitleDisplayMode(.large)
.toolbar {
    ToolbarItem(placement: .largeTitle) {
        Text("Field notebook").font(.largeTitle.bold())
            .frame(maxWidth: .infinity, alignment: .leading)
    }
    ToolbarItem(placement: .largeSubtitle) {
        Text("Light studies · Volume 1").foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
```

### Cancel, confirm, and delete in a sheet

Look for Cancel, Save, and the red trash command around the sheet heading. On iPhone all three sit at the top. Duo keeps the text buttons at the top and moves the trash symbol to the side. [Open the sheet example](../toolbar-action-roles/README.md)

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Cancel, confirm, and delete in a sheet on iPhone 18 Pro](../toolbar-action-roles/captures/ios-27-0-atlas-comparison-studio-27-placement-1794865458.856.png)](../toolbar-action-roles/captures/ios-27-0-atlas-comparison-studio-27-placement-1794865458.856.png "Crop 0 0 1 .29") | [![Cancel, confirm, and delete in a sheet on iPhone Duo](../toolbar-action-roles/captures/ios-27-1-atlas-iphone-duo-placement-1794865760.357.png)](../toolbar-action-roles/captures/ios-27-1-atlas-iphone-duo-placement-1794865760.357.png) |

```swift
ToolbarItem(placement: .cancellationAction) {
    Button("Cancel", role: .cancel) { editing = false }
}
ToolbarItem(placement: .confirmationAction) {
    Button("Save") {
        title = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        notes = draftNotes
        editing = false
    }
}
ToolbarItem(placement: .destructiveAction) {
    Button("Delete", systemImage: "trash", role: .destructive) {
        confirmDelete = true
    }
}
```

### Above the keyboard

With Title focused, the up and down arrows and Done belong to the keyboard accessory. They move or clear focus in this form. [Open the keyboard example](../keyboard-toolbars/README.md)

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Above the keyboard on iPhone 18 Pro](../keyboard-toolbars/captures/ios-27-0-atlas-comparison-studio-27-default-1794859471.42.png)](../keyboard-toolbars/captures/ios-27-0-atlas-comparison-studio-27-default-1794859471.42.png "Crop 0 .51 1 .26") | [![Above the keyboard on iPhone Duo](../keyboard-toolbars/captures/ios-27-1-atlas-iphone-duo-default-1794865201.475.png)](../keyboard-toolbars/captures/ios-27-1-atlas-iphone-duo-default-1794865201.475.png) |

```swift
ToolbarItemGroup(placement: .keyboard) {
    Button("Previous field", systemImage: "chevron.up") { move(-1) }
        .disabled(focused == .title)
    Button("Next field", systemImage: "chevron.down") { move(1) }
        .disabled(focused == .note)
    Spacer()
    Button("Done") { focused = nil }
}
```

### Two groups with a fixed gap

Look for two glass backgrounds separated by a short gap. The first pair changes formatting and the second pair changes type size. [Compare joined, fixed, flexible, and background-hidden groups](../toolbar-groups/README.md)

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Two groups with a fixed gap on iPhone 18 Pro](../toolbar-groups/captures/ios-27-0-atlas-comparison-studio-27-separated-1794859540.4.png)](../toolbar-groups/captures/ios-27-0-atlas-comparison-studio-27-separated-1794859540.4.png "Crop 0 .875 1 .125") | [![Two groups with a fixed gap on iPhone Duo](../toolbar-groups/captures/ios-27-1-atlas-iphone-duo-separated-1794865453.249.png)](../toolbar-groups/captures/ios-27-1-atlas-iphone-duo-separated-1794865453.249.png) |

```swift
ToolbarItemGroup(placement: .bottomBar) {
    Toggle("Bold", systemImage: "bold", isOn: $bold)
    Toggle("Italic", systemImage: "italic", isOn: $italic)
}
ToolbarSpacer(.fixed, placement: .bottomBar)
ToolbarItemGroup(placement: .bottomBar) {
    Button("Smaller", systemImage: "textformat.size.smaller") { size = max(20, size - 2) }
    Button("Larger", systemImage: "textformat.size.larger") { size = min(48, size + 2) }
}
```

### Inside the overflow menu

Both captures show the native More menu after a tap. Reset is explicitly assigned to overflow. Show caption also overflows on iPhone. Duo has room to keep its caption button in the side bar, so its open menu contains only Reset. [Compare the closed bar with the open menu](../toolbar-overflow/README.md)

| iPhone 18 Pro · iOS 27.0 | iPhone Duo · iOS 27.1 |
| --- | --- |
| [![Inside the overflow menu on iPhone 18 Pro](../toolbar-overflow/captures/ios-27-0-atlas-comparison-studio-27-open-1794859563.396.png)](../toolbar-overflow/captures/ios-27-0-atlas-comparison-studio-27-open-1794859563.396.png "Crop .28 .045 .72 .17") | [![Inside the overflow menu on iPhone Duo](../toolbar-overflow/captures/ios-27-1-atlas-iphone-duo-open-1794865482.056.png)](../toolbar-overflow/captures/ios-27-1-atlas-iphone-duo-open-1794865482.056.png) |

```swift
ToolbarOverflowMenu {
    Button("Reset", systemImage: "arrow.counterclockwise") {
        saved = false
        copies = 0
    }
}
```

## Usage guide

### Choose a placement

Start with the action’s job. If Save finishes a sheet, give it `.confirmationAction`. If Save bookmarks the article you’re reading, `.primaryAction` expresses its importance. If the design calls for a row of tools along the bottom, give those tools `.bottomBar`. The following positions describe an iPhone with horizontal bars. The same declarations adapt on Duo. [Apple’s placement reference](https://developer.apple.com/documentation/swiftui/toolbaritemplacement)

| Placement | Where it goes and when to use it |
| --- | --- |
| `.automatic` | The default for `ToolbarItem { … }`. In a standard iPhone navigation bar, ordinary actions go on the trailing side. |
| `.topBarLeading`, `.topBarTrailing` | Request a particular end of the top bar. Leading and trailing follow the interface’s reading direction. Older examples call these `.navigationBarLeading` and `.navigationBarTrailing`. |
| `.navigation` | For moving between contexts. Usually leading. In compact width, a system Back button can move your navigation action to the primary-action position. |
| `.primaryAction`, `.secondaryAction` | Use the first for a frequent action such as Compose, normally at the trailing end. Use the second for a supporting command such as Duplicate. Secondary commands normally start in the overflow menu. The toolbar’s role and available space influence their presentation. |
| `.topBarPinnedTrailing` | On iOS 27+, reserve the trailing end for a prominent action. It can still enter overflow when an active search needs the space. |
| `.principal` | The prominent center position. A custom principal view, such as a document switcher, takes precedence over the visible navigation title. |
| `.title`, `.largeTitle`, `.subtitle`, `.largeSubtitle` | Replace one part of the navigation heading. The title/subtitle placements appear in the inline state and their large counterparts in the expanded state. The distinct slots are available on iOS 26+. With a current SDK, `.title` falls back to `.principal` on earlier systems. |
| `.bottomBar`, `.status` | Put actions such as Previous and Next in the bottom toolbar. Use `.status` for centered, read-only information such as “Last synced just now.” |
| `.confirmationAction`, `.cancellationAction`, `.destructiveAction` | In a modal task, Save or Done goes on the primary side, Cancel on the leading side, and a destructive alternative such as Discard on the trailing side. Use `Button(role: .destructive)` to express the destructive meaning of the control itself. |
| `.keyboard` | Put field-specific actions above the software keyboard, or at the bottom of the screen with a hardware keyboard. Use focus state to change the available commands as the user moves between fields. |

### Order and ownership

Attach `.toolbar` to the destination that owns the actions inside a `NavigationStack`, or to the relevant column of a `NavigationSplitView`. Pushing a detail screen then brings its own title and actions into context. Give a presented editor its own navigation container and declare Cancel and Save inside the sheet. [Modal action example](../toolbar-action-roles/README.md)

Within a placement, declare related controls in the sequence you want people to read them. If the order of a set matters, declare the siblings together in one group. SwiftUI exposes no numeric position within the bar. For Previous, count, Next, the full example uses one bottom group with a `Spacer()` on either side of the count. For a status message that belongs in the system’s center slot, use `.status` directly. Across placements the container orders the slots. Moving a trailing item earlier in the source cannot put it ahead of the system Back button. [Navigation placement](https://developer.apple.com/documentation/swiftui/toolbaritemplacement/navigation) · [Status placement](https://developer.apple.com/documentation/swiftui/toolbaritemplacement/status)

Keep `.navigationTitle` on the destination even when drawing a custom inline title. A pushed screen can use the previous destination’s title for Back. If a custom view should appear only when the title collapses, give it `.title` and provide a regular `.navigationTitle` for the expanded state. On iOS 26+, `DefaultToolbarItem(kind: .search, placement: .bottomBar)` can reposition the system search control for a searchable screen. [Inline title](https://developer.apple.com/documentation/swiftui/toolbaritemplacement/title) · [DefaultToolbarItem](https://developer.apple.com/documentation/swiftui/defaulttoolbaritem)

A toolbar also has a role. Apply `.toolbarRole(.editor)` to a destination that edits a document, or `.toolbarRole(.browser)` to a browsing interface. The role helps the container interpret all its items. The placement on each item still expresses what that particular command does. [Toolbar roles](https://developer.apple.com/documentation/swiftui/view/toolbarrole%28_%3A%29)

### Grouping and spacing

Use a `ToolbarItem` for one independently placed control. Use an **unlabeled** `ToolbarItemGroup` for several controls with the same placement. Each direct child becomes a toolbar item, so the system can size and arrange the buttons individually. An `HStack` inside one `ToolbarItem` gives the toolbar a single composite view. That’s useful for a custom readout, but the bar can’t move individual buttons out of that stack as space changes. [ToolbarItemGroup](https://developer.apple.com/documentation/swiftui/toolbaritemgroup)

Use a **labeled** group for a family of commands that can collapse into one menu. This example offers the same two toggles inline or under Format, as space permits. A plain `Menu` is the choice when those commands should always open from a single button. [Labeled groups](https://developer.apple.com/documentation/swiftui/toolbaritemgroup/init%28placement%3Acontent%3Alabel%3A%29) · [Toolbar menus](../toolbar-menus/README.md)

```swift
import SwiftUI

struct FormattingTools: ToolbarContent {
    @Binding var bold: Bool
    @Binding var italic: Bool

    var body: some ToolbarContent {
        ToolbarItemGroup(placement: .bottomBar) {
            Toggle("Bold", systemImage: "bold", isOn: $bold)
            Toggle("Italic", systemImage: "italic", isOn: $italic)
        } label: {
            Label("Format", systemImage: "textformat")
        }
    }
}
```

Add `FormattingTools(bold: $bold, italic: $italic)` inside the destination’s `.toolbar` closure. A reusable `ToolbarContent` type preserves the placement and grouping declarations. Put an `if` around an item in that closure to make it conditional on selection or editing mode. Use `.disabled(…)` on the control when its position should stay visible but the action is temporarily unavailable. [Selection toolbars](../selection-toolbars/README.md)

On iOS 26+, adjacent items can share one glass background even when declared in separate groups. Put a `ToolbarSpacer(.fixed, placement: .bottomBar)` between two sets to give them a visible break. Use `.flexible` to distribute spare room along a horizontal bar. Apply `.sharedBackgroundVisibility(.hidden)` to the item or group to leave its content visible on its own without the shared glass. The Notebook example shows all three arrangements. [Compare grouping on iPhone and Duo](../toolbar-groups/README.md)

### Overflow and visibility

A Back button, a long title, active search, or larger text can change how many actions fit. Give symbol buttons a meaningful title, for example `Button("Bookmark", systemImage: "bookmark") { … }`. The system can use the symbol in the bar and the title in the overflow menu and for VoiceOver. Keep distinct labels for actions such as Previous and Next even when they share a background. [Apple’s toolbar design guidance](https://developer.apple.com/design/human-interface-guidelines/toolbars)

On iOS 27+, attach `.visibilityPriority(.high)` to the item containing a frequent action and `.visibilityPriority(.low)` to a less frequent one. SwiftUI moves the lower-priority item to overflow first. `.automatic` leaves the decision to the system. `.init(higherThan:)` and `.init(lowerThan:)` express finer distinctions. For a command that should always live in the system overflow menu, declare it in `ToolbarOverflowMenu { … }` inside `.toolbar`. [Priority example](../toolbar-overflow/README.md) · [ToolbarOverflowMenu](https://developer.apple.com/documentation/swiftui/toolbaroverflowmenu)

Visibility has several scopes. An `if` in the toolbar builder omits an item on every Atlas runtime. From iOS 26.4, `.hidden(condition)` on toolbar content can also hide an item. On the enclosing view, `.toolbarVisibility(.hidden, for: .bottomBar)` hides the whole bottom bar. `.toolbarBackground(…)` changes the bar’s backdrop, while `.sharedBackgroundVisibility(…)` addresses an item’s glass. The IDs in `.toolbar(id:content:)` and `ToolbarItem(id:placement:content:)` identify customizable toolbars and commands on supported platforms. On iPhone, these toolbars use the standard layout. SwiftUI’s user customization editor is platform-specific. [Item visibility](https://developer.apple.com/documentation/swiftui/toolbarcontent/hidden%28_%3A%29) · [Toolbar customization](https://developer.apple.com/documentation/swiftui/view/toolbar%28id%3Acontent%3A%29)

### iPhone Duo

Build with the iOS 27.1 SDK or later and let the navigation container place the controls. On the outer display and on the inner display in landscape, eligible top and bottom items can share a vertical bar. The open inner display in portrait uses horizontal bars. In a split view the detail column contributes to the vertical bar. A sheet on the outer display can have vertical controls, while a centered sheet on the inner display uses horizontal controls. [Prepare your app for iPhone Duo](https://developer.apple.com/videos/play/tech-talks/111461/) · [Design for iPhone Duo](https://developer.apple.com/videos/play/tech-talks/111466/)

Read the vertical bar from the top. Back or Close comes first, then a prominent pinned action, followed by the other groups. Bottom-bar actions retain their association with the lower part of the bar. When vertical space gets tight, items generally overflow from the bottom up. Set visibility priorities for the actions people need most. The bar’s physical side follows the hardware even in a right-to-left interface. A fixed toolbar spacer retains its minimum gap, while a flexible spacer takes zero space vertically. These rules make a native group of buttons more adaptable than a manually padded row. [Ordering and spacing on Duo](https://developer.apple.com/videos/play/tech-talks/111462/)

The vertical bar has a fixed width. A button with a symbol and title can use its symbol there. Text-only controls and custom views generally stay horizontal. Starting in iOS 27.1, apply `.axisBehavior(.verticalPreferred)` to a toolbar item whose custom content fits a narrow column. Use `.horizontalOnly` for a wide segmented control or an essential amount of text. Such an item needs an available horizontal bar to appear. Read `@Environment(\.toolbarVerticalEdge)` for the active vertical edge when adapting a custom layout. At the container level, `.toolbarVerticalBehavior(.disabled)` requests horizontal bars for a screen that needs the width, such as a calculator. [ToolbarItemAxisBehavior](https://developer.apple.com/documentation/swiftui/toolbaritemaxisbehavior) · [Vertical bar behavior](https://developer.apple.com/documentation/swiftui/view/toolbarverticalbehavior%28_%3A%29)

For example, a Select button that turns into a text-only Done button can stay on one axis for the whole interaction. Place this reusable item inside the enclosing view’s `.toolbar` closure.

```swift
import SwiftUI

struct SelectionTool: ToolbarContent {
    @Binding var selecting: Bool

    var body: some ToolbarContent {
        if #available(iOS 27.1, *) {
            item.axisBehavior(.horizontalOnly)
        } else {
            item
        }
    }

    private var item: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            if selecting {
                Button("Done") { selecting = false }
            } else {
                Button("Select", systemImage: "checkmark.circle") { selecting = true }
            }
        }
    }
}
```

### Keep Edit and Done together

See [the same toolbar item before and after tapping Edit on Duo](../edit-done-toolbar-axis/README.md).

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792766941.754.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792766679.173.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792768852.505.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-default-1794858353.61.png)

### iPhone 18 Pro · iOS 27.0

Navigation and pinned actions. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-actions-1794860213.428.png)

### iPhone 18 Pro · iOS 27.0

Top edges and bottom bar. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-edges-1794860224.753.png)

### iPhone 18 Pro · iOS 27.0

Inline title and subtitle. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-inline-heading-1794860235.182.png)

### iPhone 18 Pro · iOS 27.0

Large title and subtitle. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-large-heading-1794860244.726.png)

### iPhone 18 Pro · iOS 27.0

Collection picker and count. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-atlas-comparison-studio-27-principal-1794860255.265.png)

### iPhone Duo · iOS 27.1

Navigation and pinned actions. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-actions-1794865495.406.png)

### iPhone Duo · iOS 27.1

Top edges and bottom bar. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-edges-1794865515.722.png)

### iPhone Duo · iOS 27.1

Inline title and subtitle. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-inline-heading-1794865527.964.png)

### iPhone Duo · iOS 27.1

Large title and subtitle. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-large-heading-1794865539.734.png)

### iPhone Duo · iOS 27.1

Collection picker and count. light appearance; Large text; en_US.

![ToolbarItem placement and ordering on iPhone Duo, iOS 27.1](captures/ios-27-1-atlas-iphone-duo-principal-1794865550.76.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](ToolbarPlacementsDemo.swift).

## Reference

[ToolbarItem](https://developer.apple.com/documentation/swiftui/toolbaritem) · [ToolbarItemPlacement](https://developer.apple.com/documentation/swiftui/toolbaritemplacement)
