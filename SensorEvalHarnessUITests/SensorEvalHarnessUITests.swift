//
//  SensorEvalHarnessUITests.swift
//  SensorEvalHarnessUITests
//
//  Created by Vinay Varma Sagi on 11/28/26.
//

import XCTest
//Loads Apple's testing framework, giving you access to XCTestCase, XCUIApplication, XCTAssertEqual, and waitForExistence

final class SensorEvalHarnessUITests: XCTestCase {
    
    
    var app: XCUIApplication!
    //var - Declares a mutable variable (a property that can be reassigned before each test and cleared afterward, unlike let which is a constant).
    //Declares app as an XCUIApplication object (your remote control for launching, tapping, and terminating the app). The ! (implicitly unwrapped optional) promises Swift that app will be initialized in setUpWithError() before any test touches it.


    override func setUpWithError() throws {
        //override - XCTestCase already has a default empty setUpWithError() method. override tells Swift you are replacing that default behavior with your own custom setup code.
        //throws - Allows this setup method to throw an error and abort cleanly if launching fails.
        
        continueAfterFailure = false
        // Stops the test immediately on the very first failed assertion so you don't get cascading errors on later screens.
        
        app = XCUIApplication()
        //Creates a fresh proxy instance targeting the app configured in your test target (SensorEvalHarness).
        
        
        app.launchArguments += ["-uitesting", "-deviceProfile", "watch_series_eval"]
        //Appends command-line flags passed to the app at launch (useful for mocking hardware profiles or resetting state).
        
        app.launch()
        //Boots the app on the Simulator and waits until it finishes launching.
    }

    override func tearDownWithError() throws {
        //Runs automatically after every test method finishes (even if the test failed).
        
        // Explicitly terminate the app after validation completes
        app.terminate()
        //Force-closes the app so the next test starts from a clean slate.
        
        app = nil
        //Releases the XCUIApplication object from memory.

    }

    func testSensorCaptureAndDiagnosticsFlow() throws {
        //Any method inside an XCTestCase whose name starts with lowercase test is automatically recognized by Xcode as an executable test case (which puts the diamond play button in the gutter).

        
        // 1. Verify Main Screen Locators & Initial Content
        let headerLabel = app.staticTexts["main_header_label"]
        //Stores a reference (query) to the UI element. let is used because we don't need to reassign headerLabel to a different element later.
        //staticTexts: Queries all non-editable text elements (Text(...) in SwiftUI) currently on screen.
        //["main_header_label"]: Where did this string come from? In ContentView.swift, we attached .accessibilityIdentifier("main_header_label") to Text("Sensor Telemetry Harness"). XCUITest matches strings inside [...] against an element's accessibilityIdentifier (or its visible text if no identifier is set).
        XCTAssertTrue(headerLabel.waitForExistence(timeout: 5), "Main header should appear on launch")
        //pauses up to 5 seconds until the element appears in the UI tree, returning true or false.
        //Fails the test with your custom message if the condition is false.
        XCTAssertEqual(headerLabel.label, "Sensor Telemetry Harness")
        
        let statusLabel = app.staticTexts["stream_status_label"]
        XCTAssertEqual(statusLabel.label, "Stream Status: Idle")
        
        let rateLabel = app.staticTexts["sampling_rate_label"]
        XCTAssertEqual(rateLabel.label, "Target Rate: 50 Hz")
        
        // 2. Trigger Sensor Stream & Validate State Change
        let startButton = app.buttons["start_stream_button"]
        XCTAssertTrue(startButton.isHittable)
        startButton.tap()
        sleep(2)
        
        XCTAssertEqual(statusLabel.label, "Stream Status: Streaming (Active)")
        
        // 3. Navigate to Diagnostics Screen
        let diagnosticsLink = app.buttons["open_diagnostics_link"]
        diagnosticsLink.tap()
        sleep(2)
        
        // 4. Validate Second Screen Elements & Calibration Threshold
        let diagHeader = app.staticTexts["diagnostics_header_label"]
        XCTAssertTrue(diagHeader.waitForExistence(timeout: 3), "Should navigate to Diagnostics screen")
        
        let verifyButton = app.buttons["verify_drift_button"]
        verifyButton.tap()
        sleep(2)
        
        let calibrationStatus = app.staticTexts["calibration_status_label"]
        XCTAssertEqual(calibrationStatus.label, "Drift Within Threshold (0.002g)")
        
        // 5. Navigate Back to Main Screen
        // SwiftUI NavigationStack automatically creates a back button with the previous navigationTitle
        let backButton = app.navigationBars.buttons["Sensor Capture"]
        XCTAssertTrue(backButton.exists, "Back button to Sensor Capture should be visible")
        backButton.tap()
        sleep(2)
        
        // 6. Confirm Return to Main Screen (tearDownWithError will close the app next)
        XCTAssertTrue(headerLabel.waitForExistence(timeout: 3), "Should return to main screen")
    }
}
