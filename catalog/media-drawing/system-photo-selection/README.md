---
id: "system-photo-selection"
title: "System photo selection"
summary: "Choose one image or a small set with PhotosPicker."
category: "Media & drawing"
family: "Photos"
order: 2601
kind: "native"
demoMinIOS: "18.0"
swiftFile: "SystemPhotoSelectionDemo.swift"
view: "SystemPhotoSelectionDemo"
captureNavigation: true
ownsNavigation: false
captureStyle: "screen"
apis: ["PhotosPicker", "PhotosPickerItem.loadTransferable"]
tags: ["photos", "selection", "loading"]
featuredOS: [27]
captureVariants:
  - {"id": "single", "label": "Choose one photo", "code": "PhotosPicker(selection: $single, matching: .images)", "action": "tap", "readyLabel": "photosView_content_scroll_view"}
  - {"id": "ordered-multiple", "manual": true, "manualReason": "Select the three local fixtures in the native picker before recording numbered selection badges.", "label": "Choose several · ordered", "code": "PhotosPicker(selection: $multiple, maxSelectionCount: 6, selectionBehavior: .ordered, matching: .images)", "action": "tap", "readyLabel": "photosView_content_scroll_view"}
  - {"id": "selected-result", "label": "Loaded selection", "code": "try await item.loadTransferable(type: Data.self)", "manual": true, "manualReason": "Confirm a real native PhotosPicker selection and wait for all three fixture images to load."}
---

# System photo selection

PhotosPicker returns user-selected items without granting general library access; loading an item can still fail if its data is unavailable.

## SwiftUI

```swift
import SwiftUI
import PhotosUI

struct ChooseAnImage: View {
    @State private var selection: PhotosPickerItem?
    @State private var image: UIImage?
    @State private var failed = false
    var body: some View {
        VStack {
            if let image { Image(uiImage: image).resizable().scaledToFit() }
            PhotosPicker("Choose image", selection: $selection, matching: .images)
            if failed { Text("The image could not be loaded. Choose it again to retry.") }
        }
        .task(id: selection) {
            guard let selection else { return }
            do {
                let data = try await selection.loadTransferable(type: Data.self)
                guard !Task.isCancelled else { return }
                image = data.flatMap(UIImage.init(data:))
                failed = image == nil
            } catch { if !Task.isCancelled { failed = true } }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![System photo selection on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792771139.082.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![System photo selection on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771962.921.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![System photo selection on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772253.436.png)

### iPhone 18 Pro · iOS 27.0

Native ordered PhotosPicker with three original local artworks selected: harbor first, forest second, mountains third; before confirming Done.. light appearance; large text; en_US.

![System photo selection on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-system-1792988653603.png)

### iPhone 18 Pro · iOS 27.0

Three original local artwork images successfully loaded from native PhotosPicker in selection order: harbor, forest, mountains; visible status is 3 images selected.. light appearance; large text; en_US.

![System photo selection on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-system-1792988733880.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SystemPhotoSelectionDemo.swift).

## Reference

[Apple: PhotosPicker](https://developer.apple.com/documentation/photokit/bringing-photos-picker-to-your-swiftui-app).
