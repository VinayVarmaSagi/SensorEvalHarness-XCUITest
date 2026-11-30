# SensorEvalHarness-XCUITest

A lightweight SwiftUI sample application and XCUITest automation suite demonstrating UI verification, navigation flow validation, and telemetry state checks for iOS sensor evaluation workflows.

## Project Structure

* **`SensorEvalHarness/`** — Two-screen SwiftUI application simulating IMU sensor stream controls (`ContentView.swift`) and hardware accelerometer drift diagnostics (`DiagnosticsView.swift`).
* **`SensorEvalHarnessUITests/`** — End-to-end XCUITest suite (`SensorEvalHarnessUITests.swift`) validating UI element locators (`accessibilityIdentifier`), dynamic state updates, screen navigation, and clean app teardown.
* **`SensorEvalHarness.xctestplan`** — Xcode Test Plan configured to retain test execution screenshots (`On, and keep all`) for debugging and reporting.

## Automated Test Flow (`testSensorCaptureAndDiagnosticsFlow`)

1. **Launch & Setup:** Launches the app with custom arguments (`-uitesting -deviceProfile watch_series_eval`).
2. **Main Screen Validation:** Verifies header text, initial stream status (`Idle`), and target sampling rate (`50 Hz`).
3. **Stream Activation:** Taps **Start IMU Stream** and asserts the status updates to `Streaming (Active)`.
4. **Navigation & Diagnostics:** Navigates to **Sensor Diagnostics & Calibration**, triggers **Verify Accelerometer Drift**, and confirms the calibration threshold message (`Drift Within Threshold (0.002g)`).
5. **Return & Teardown:** Navigates back to the main **Sensor Capture** screen and terminates the app cleanly.

## How to Run the Tests

### Option 1: Using Xcode
1. Open `SensorEvalHarness.xcodeproj` in Xcode.
2. Select an iOS Simulator (e.g., **iPhone 17**) from the top destination toolbar.
3. Press **`Cmd + U`** to build and execute the UI test suite.
4. Open the **Report Navigator (`Cmd + 9`)** to inspect step-by-step logs and captured screenshots.

### Option 2: Using Terminal (`xcodebuild`)
```bash
xcodebuild test \
  -project SensorEvalHarness.xcodeproj \
  -scheme SensorEvalHarness \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -resultBundlePath ./TestResults.xcresult
```
