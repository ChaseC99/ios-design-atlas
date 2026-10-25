import XCTest

@MainActor
final class SystemSurfaceBehaviorTests: XCTestCase {
    override func setUpWithError() throws { continueAfterFailure = false }

    func testNotificationAttachmentAndMarkReadAction() {
        let app = XCUIApplication()
        app.launchArguments = ["--entry", "local-notifications"]
        app.launch()
        defer { app.terminate() }
        let remove = app.buttons["Remove sample"]
        XCTAssertTrue(remove.waitForExistence(timeout: 10))
        remove.tap()
        app.buttons["Schedule sample in 5 seconds"].tap()
        let system = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let allow = system.alerts.buttons["Allow"]
        if allow.waitForExistence(timeout: 2) { allow.tap() }
        let scheduled = app.staticTexts.containing(NSPredicate(format: "label BEGINSWITH %@", "Sample scheduled")).firstMatch
        XCTAssertTrue(scheduled.waitForExistence(timeout: 8), app.debugDescription)
        XCUIDevice.shared.press(.home)
        let notification = system.descendants(matching: .any)
            .matching(NSPredicate(format: "label == %@", "A moment to read")).firstMatch
        XCTAssertTrue(notification.waitForExistence(timeout: 15), system.debugDescription)
        notification.press(forDuration: 1.2)
        let markRead = system.buttons["Mark as read"]
        XCTAssertTrue(markRead.waitForExistence(timeout: 5), system.debugDescription)
        let expanded = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        expanded.name = "atlas--local-notifications--expanded-actions"
        expanded.lifetime = .keepAlways
        add(expanded)
        markRead.tap()
        app.activate()
        XCTAssertTrue(app.staticTexts["Marked as read"].waitForExistence(timeout: 5), app.debugDescription)
        remove.tap()
        XCTAssertTrue(app.staticTexts["Sample removed."].exists)
    }
}
