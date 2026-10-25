---
id: "search-tokens"
title: "Search tokens"
summary: "Tokens turn structured constraints into removable items inside the native search field."
category: "Search"
family: "Search fields"
order: 1404
kind: "native"
demoMinIOS: "18.0"
swiftFile: "SearchTokensDemo.swift"
view: "SearchTokensDemo"
captureNavigation: true
ownsNavigation: false
captureKeyboard: true
apis: ["searchable(tokens:)", "searchCompletion", "Identifiable"]
tags: ["tokens", "structured search", "suggested tokens"]
---

# Search tokens

Tokens turn structured constraints into removable items inside the native search field.

## SwiftUI

```swift
import SwiftUI

struct TokenSearch: View {
    struct Token: Identifiable { let id: String }
    @State private var query = ""
    @State private var tokens: [Token] = []
    @State private var suggestions = [Token(id: "Coast"), Token(id: "Quiet")]

    var body: some View {
        NavigationStack {
            Text(tokens.map(\.id).joined(separator: ", "))
                .searchable(text: $query, tokens: $tokens, suggestedTokens: $suggestions) {
                    Text($0.id)
                }
        }
    }
}
```

## Captures

<!-- captures:start -->
### iPhone 16 Pro · iOS 18.5

default. light appearance; Large text; en_US.

![Search tokens on iPhone 16 Pro, iOS 18.5](captures/ios-18-5-iphone-16-pro-default-1792770972.948.png)

### iPhone 17 Pro · iOS 26.5

default. light appearance; Large text; en_US.

![Search tokens on iPhone 17 Pro, iOS 26.5](captures/ios-26-5-iphone-17-pro-default-1792771855.908.png)

### iPhone 18 Pro · iOS 27.0

default. light appearance; Large text; en_US.

![Search tokens on iPhone 18 Pro, iOS 27.0](captures/ios-27-0-iphone-18-pro-default-1792772063.076.png)
<!-- captures:end -->

## Full example

[Open the complete runnable example](SearchTokensDemo.swift).

## Reference

[Apple: searchable(tokens:)](https://developer.apple.com/documentation/swiftui/performing-a-search-operation).
