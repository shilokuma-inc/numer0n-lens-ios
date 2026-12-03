//
//  Numer0nLensUITests.swift
//  Numer0nLensUITests
//
//  Created by 村石拓海 on 2021/12/08.
//

import XCTest

class Numer0nLensUITests: XCTestCase {
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launchArguments = ["-skipTutorial"]
        app.launch()

        // Use recording to get started writing UI tests.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    /// スタート画面の下に、アプリのバージョンとビルド番号が出ること。
    func testStartScreenShowsAppVersion() {
        let app = XCUIApplication()
        app.launchArguments = ["-skipTutorial"]
        app.launch()

        let appVersion = app.staticTexts["appVersionText"]
        XCTAssertTrue(appVersion.waitForExistence(timeout: 5))
        XCTAssertTrue(appVersion.label.hasPrefix("バージョン "), appVersion.label)
        XCTAssertTrue(appVersion.label.contains("（ビルド "), appVersion.label)
    }

    /// App Store 用のスクリーンショットの撮影モードでは、バージョンを出さないこと。
    func testScreenshotDemoHidesAppVersion() {
        let app = XCUIApplication()
        app.launchArguments = ["-screenshot-demo", "-screenshot-scene", "start"]
        app.launch()

        XCTAssertTrue(app.buttons["ゲームを始める"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["appVersionText"].exists)
    }

    /// スタート画面の下と、ライセンスの画面の先頭に、アプリの著作権表示が出ること。
    func testCopyrightIsShownOnStartAndLicenseScreens() {
        let app = XCUIApplication()
        app.launchArguments = ["-skipTutorial"]
        app.launch()

        let startCopyright = app.staticTexts["appCopyrightText"]
        XCTAssertTrue(startCopyright.waitForExistence(timeout: 5))
        XCTAssertEqual(startCopyright.label, "© 2026 Takumi Muraishi")

        app.buttons["フォントのライセンス"].tap()

        let licenseCopyright = app.staticTexts["licenseCopyrightText"]
        XCTAssertTrue(licenseCopyright.waitForExistence(timeout: 5))
        XCTAssertEqual(licenseCopyright.label, "© 2026 Takumi Muraishi. All rights reserved.")
    }

    func testLaunchPerformance() throws {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
            // This measures how long it takes to launch your application.
            measure(metrics: [XCTApplicationLaunchMetric()]) {
                let app = XCUIApplication()
                app.launchArguments = ["-skipTutorial"]
                app.launch()
            }
        }
    }
}
