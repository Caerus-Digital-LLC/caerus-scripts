# Fastlane Screenshots Setup Guide

Complete step-by-step instructions for setting up automated iOS screenshots in any project.

---

## Step 1: Copy Template Files to Your New Project

```bash
# Navigate to your new project
cd /path/to/YourNewProject

# Copy the template files
cp /path/to/ScreenshotsTemplate/Gemfile .
cp /path/to/ScreenshotsTemplate/update_simulators.sh .
cp -r /path/to/ScreenshotsTemplate/fastlane .

# Make the update script executable
chmod +x update_simulators.sh
```

**Important:** The script requires this directory structure:
```
YourProject/
├── fastlane/
│   └── Fastfile
├── update_simulators.sh
└── Gemfile
```

---

## Step 2: Install Dependencies

```bash
# Install Ruby gems
bundle install

# Install xcparse (one-time system requirement)
brew install chargepoint/xcparse/xcparse
```

---

## Step 3: Edit the Fastfile (3 Changes Required)

Open `fastlane/Fastfile` in your editor.

### Change #1 - Line 36: Update Project Name

**Find:**
```ruby
-project ../DiscoTime.xcodeproj \
```

**Change to:**
```ruby
-project ../YourProjectName.xcodeproj \
```

### Change #2 - Line 37: Update Scheme Name

**Find:**
```ruby
-scheme DiscoTimeUITests \
```

**Change to:**
```ruby
-scheme YourProjectNameUITests \
```

💡 **How to find your scheme name:**
- Open Xcode
- Go to: Product → Scheme → Manage Schemes
- Look for your UI test scheme (usually `YourProjectNameUITests`)

### Change #3 - Create App Store Simulators

**This setup uses automatic simulator detection!** The script looks for simulators with specific naming patterns:
- `1_AS_*` (iPhone 5.5")
- `2_AS_*` (iPhone 6.3")
- `3_AS_*` (iPhone 6.5")
- `4_AS_*` (iPhone 6.9")
- `5_AS_*` (iPad 12.9")
- `6_AS_*` (iPad 13")

**Create your simulators in Xcode:**
1. Open Xcode
2. Go to: Window → Devices and Simulators
3. Click the "+" button to add a new simulator
4. Name them with the pattern above (e.g., `2_AS_IPHONE_6.3`)
5. Select the appropriate device type and iOS version

**Example simulator names:**
```
2_AS_IPHONE_6.3  → iPhone 16 Pro, iOS 26.0
3_AS_IPHONE_6.5  → iPhone 16 Pro Max, iOS 26.0
4_AS_IPHONE_6.9  → iPhone 16 Pro Max, iOS 26.0
```

**The Fastfile will automatically update the simulator list when you run `fastlane screenshots`!**

No manual UUID configuration needed - the `update_simulators.sh` script handles it automatically.

---

## Step 4: Add Screenshot Code to Your UI Tests

Open your UI test file (e.g., `YourProjectUITests/YourProjectUITests.swift`)

Add this code:

```swift
import XCTest

final class YourProjectUITests: XCTestCase {

    @MainActor
    override func setUp() {
        super.setUp()
        let app = XCUIApplication()
        app.launchArguments.append("-UITestingDisableSystemAlerts")
        app.launchEnvironment["SIMULATOR_DISABLE_NOTIFICATIONS"] = "1"
        app.launch()
        sleep(2)
        dismissAnySystemAlerts()
    }

    func dismissAnySystemAlerts() {
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        
        let dismissButtons = [
            "Not Now","Don't Allow", "Cancel","Dismiss","Later","Not Now"
        ]
        
        for buttonText in dismissButtons {
            let button = springboard.buttons[buttonText]
            if button.exists && button.isHittable {
                button.tap()
                sleep(1)
                break
            }
        }
        
        let alerts = springboard.alerts
        if alerts.count > 0 {
            // Tap outside the alert area
            springboard.coordinate(withNormalizedOffset: CGVector(dx: 0.1, dy: 0.1)).tap()
        }
    }

    func launchAndDisableNotifications(_ app: XCUIApplication) {
        app.launchArguments.append(contentsOf: [
            "-UITestingDisableSystemAlerts",
            "-com.apple.CoreData.ConcurrencyDebug", "1"
        ])
        
        app.launchEnvironment["SIMULATOR_DISABLE_NOTIFICATIONS"] = "1"
        app.launchEnvironment["OS_ACTIVITY_MODE"] = "disable"
        
        app.launch()
    }

    func takeScreenshot(_ name: String) {
        let screenshot = XCUIScreen.main.screenshot()
        let attachment = XCTAttachment(screenshot: screenshot)
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    func hitToDismiss(_ item: XCUIElement) {
        let coordinate = item.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
        coordinate.tap()
        sleep(2)
    }

    func testScreenshots() throws {
        let app = XCUIApplication()
        launchAndDisableNotifications(app)
        sleep(3)
        dismissAnySystemAlerts()
        takeScreenshot("01-Launch")

        //Add additional screenshot suff here:
//------------ Examples ------------------------//
        // MARK: 👉 DatePicker
        let datePicker = app.datePickers["datePicker"]
        datePicker.tap()
        sleep(1)
        takeScreenshot("02-DatePicker")
        hitToDismiss(datePicker)

        // MARK: 👉 StylePicker
        let stylePicker = app.buttons["stylePicker"]
        stylePicker.tap()
        sleep(2)
        takeScreenshot("03-StylePicker-Open")
        
        // Select the second option from the style picker
        let secondStyleOption = app.buttons.element(boundBy: 1) // Index 1 = second button
        if secondStyleOption.exists && secondStyleOption.isHittable {
            secondStyleOption.tap()
            sleep(1)
            takeScreenshot("03-StylePicker-Selected")
        }
        
        let copyButton = app.buttons["copyButton"]
        XCTAssertTrue(copyButton.waitForExistence(timeout: 2), "Copy button doesn't exist")
        XCTAssertTrue(copyButton.isHittable, "Copy button should be hittable")
        copyButton.firstMatch.tap()
        sleep(1)
        takeScreenshot("04-CopyButton")

        // Add more screenshots as needed...
    }
}
```

**Important:**
- `attachment.name` becomes the filename (e.g., "01-Launch" → "01-Launch.png")
- `attachment.lifetime = .keepAlways` is REQUIRED
- Add `sleep(1)` between screenshots to let animations finish

---

## Step 5: Generate Screenshots

```bash
fastlane screenshots
```

**Output will be:**
```
screenshots/
└── iPhone 15 Pro/
    ├── 01-Launch.png
    ├── 02-MainScreen.png
    └── ...
```

If you added multiple simulators:
```
screenshots/
├── iPhone 15 Pro/
│   ├── 01-Launch.png
│   └── 02-MainScreen.png
├── iPhone 15 Pro Max/
│   ├── 01-Launch.png
│   └── 02-MainScreen.png
└── iPad Pro/
    ├── 01-Launch.png
    └── 02-MainScreen.png
```

---

## Troubleshooting

### "Scheme not found"
- Open Xcode → Product → Scheme → Manage Schemes
- Copy the exact scheme name
- Update line 32 in Fastfile

### "Simulator not found"
- Run: `xcrun simctl list devices`
- Copy the UUID (in parentheses)
- Update lines 10-16 in Fastfile

### "xcparse: command not found"
```bash
brew install chargepoint/xcparse/xcparse
```

### Build fails
```bash
# Clean derived data
rm -rf ~/Library/Developer/Xcode/DerivedData

# Try again
fastlane screenshots
```

### No screenshots generated
- Check that UI tests have `attachment.lifetime = .keepAlways`
- Make sure test actually runs (check for test errors)
- Verify screenshots folder exists after test runs

---

## Summary

**Files to copy:**
- ✅ `Gemfile`
- ✅ `update_simulators.sh`
- ✅ `fastlane/Fastfile`

**What to edit:**
- 📝 `fastlane/Fastfile` - 2 lines only (project name and scheme name)
- 📝 Your UI test file - add screenshot code

**What to run:**
1. `bundle install`
2. Add screenshot code to UI tests
3. `fastlane screenshots`

---

## That's It!

You now have automated screenshot generation for iOS that:
- ✅ Works on any iOS project
- ✅ Supports multiple simulators
- ✅ Organizes screenshots by device
- ✅ Automatically detects App Store simulators
- ✅ Only requires editing 2 lines per project (project name and scheme)
