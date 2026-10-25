---
id: "conditional-validation-form"
title: "Conditional forms and validation"
summary: "Required fields and conditional questions make the form respond to the choices already made."
category: "Forms"
family: "Forms"
order: 2503
kind: "native"
demoMinIOS: "18.0"
swiftFile: "ConditionalValidationFormDemo.swift"
view: "ConditionalValidationFormDemo"
captureNavigation: true
ownsNavigation: false
apis: ["Form", "Picker", "Stepper", "onChange"]
tags: ["required", "optional", "dependent", "inline validation", "submit validation"]
---

# Conditional forms and validation

Required fields and conditional questions make the form respond to the choices already made.

## SwiftUI

```swift
import SwiftUI

struct ConditionalGuestForm: View {
    @State private var attending = true
    @State private var guests = 1
    @State private var notes = ""

    var body: some View {
        Form {
            Toggle("I’ll be there", isOn: $attending)
            if attending {
                Stepper("Guests: \(guests)", value: $guests, in: 1...6)
                TextField("Dietary notes · optional", text: $notes, axis: .vertical)
            }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Conditional forms and validation on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792770576.485.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Conditional forms and validation on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771448.15.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Conditional forms and validation on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792771498.446.png)
<!-- captures:end -->

## Example notes

All changes stay in this example; no account or remote data is modified.

## Full example

[Open the complete runnable example](ConditionalValidationFormDemo.swift).

## Reference

[Apple: Form](https://developer.apple.com/documentation/swiftui/form).
