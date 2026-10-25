//
//  AtlasApp.swift
//  Atlas
//
//  Created by Chase Carnaroli on 10/23/26.
//

import SwiftUI

@main
struct AtlasApp: App {
    init() {
        // Register before the system delivers a notification action on a cold launch.
        _ = AtlasNotificationSample.shared
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
