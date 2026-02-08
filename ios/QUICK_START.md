# Quick Start Guide - Building the Native App

## Step-by-Step Instructions

### 1. Prerequisites Check
Ensure you have:
- **Xcode 14+** installed (get from App Store)
- **macOS 12+** or later
- **Apple ID** for development/testing

### 2. Open the Xcode Project
```bash
cd /Users/rhys/personal-projects/quick-timer/ios
open IntervalBuzzer.xcodeproj
```

### 3. Configure Signing (First Time Only)
1. In Xcode, click on the "IntervalBuzzer" project in the left panel
2. For each target (IntervalBuzzer and IntervalBuzzerWatch):
   - Select the target
   - Go to the "Signing & Capabilities" tab
   - Under "Team", select your Apple ID from the dropdown
   - Xcode will auto-generate provisioning profiles

### 4. Run on iPhone Simulator

**Option A: Run from Xcode (Easiest)**
1. At the top of Xcode, ensure the scheme says "IntervalBuzzer"
2. Select a simulator from the dropdown (e.g., "iPhone 15")
3. Press **Cmd + R** or click the ▶️ Play button
4. Wait for the simulator to launch and the app to appear

**Option B: Command Line**
```bash
# Build and run on iPhone 15 simulator
xcodebuild -scheme IntervalBuzzer -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 15' -derivedDataPath build build

# Or use simctl to launch directly
xcrun simctl launch booted com.yourcompany.IntervalBuzzer
```

### 5. Run on Apple Watch Simulator

**Option A: Run from Xcode**
1. Change the scheme to "IntervalBuzzerWatch" (dropdown at the top)
2. Select a Watch simulator (e.g., "Apple Watch Series 9 - 45mm")
3. Press **Cmd + R**
4. The Watch app will launch in the Watch simulator

**Option B: Run Both Simultaneously (Best Experience)**
1. Open two Xcode windows or split your screen
2. In first window: Select iPhone scheme → Run
3. In second window: Select Watch scheme → Run
4. Now you can test the communication between devices

### 6. Testing the App

#### On iPhone:
1. Set minutes and seconds
2. Tap "Start Buzzing"
3. You should hear a buzz sound and feel haptic feedback
4. Watch the countdown timer

#### On Apple Watch:
1. Use the steppers to adjust minutes and seconds
2. Tap "Start" button
3. Watch will show buzz count and countdown
4. Feel the haptic feedback on your wrist!

#### Testing Inter-Device Sync:
1. Start timer on iPhone
2. Watch the Apple Watch simulator - it should sync and show same state
3. Stop timer on Watch - iPhone timer should stop too

## Common Issues & Solutions

### Issue: "Unknown identifier" error when building
**Solution:**
- Clean build folder: **Cmd + Shift + K**
- Delete derived data:
  ```bash
  rm -rf ~/Library/Developer/Xcode/DerivedData/*
  ```
- Rebuild: **Cmd + B**

### Issue: Signing failure / Team not available
**Solution:**
1. Go to Xcode → Preferences → Accounts
2. Click "+"  to add your Apple ID
3. Sign in with your Apple ID
4. Return to project settings and select your team

### Issue: Simulator not launching
**Solution:**
```bash
# Close all simulators
xcrun simctl shutdown all

# Erase and reset all simulators
xcrun simctl erase all

# Reopen Xcode and try running again
```

### Issue: Audio not working in simulator
**Solution:**
- Simulators support audio through macOS speakers/headphones
- Check System Preferences → Sound to ensure output is enabled
- Rebuild project: **Cmd + Shift + K** then **Cmd + B**

### Issue: Watch app not appearing in iPhone's Watch app list
**Solution:**
1. Ensure Watch target is added to scheme:
   - Scheme → Edit Scheme
   - Select "Build" tab
   - Check both IntervalBuzzer and IntervalBuzzerWatch are listed
2. Build Clean: **Cmd + Shift + K**
3. Rebuild: **Cmd + B**

## File Breakdown

### iPhone App Files
- **IntervalBuzzer.swift**: Entry point with @main attribute
- **ContentView.swift**: UI with form for settings and active timer view
- **TimerModel.swift**: All business logic (timers, audio, haptics, notifications)

### Watch App Files
- **IntervalBuzzerWatch.swift**: Watch app entry point
- **ContentView.swift**: Compact watch UI
- **WatchTimerModel.swift**: Watch-specific timer logic

### Shared Files
- **WatchConnectivityManager.swift**: Handles iPhone ↔ Watch communication

## Next Steps

1. **Test on Real Device**: 
   - Connect iPhone and Apple Watch
   - Select "iPhone" instead of simulator in scheme
   - Xcode will deploy to both devices

2. **Customize Appearance**:
   - Edit colors in ContentView.swift
   - Add app icon to Assets.xcassets

3. **Submit to App Store**:
   - Create account on App Store Connect
   - Create app listing
   - Archive and upload build
   - Submit for review

## Useful Xcode Shortcuts

- **Cmd + B**: Build project
- **Cmd + Shift + B**: Build for running
- **Cmd + R**: Run on selected simulator/device
- **Cmd + Shift + K**: Clean build folder
- **Cmd + :** (colon): Open build settings
- **Cmd + 0**: Toggle left navigator panel
- **Cmd + Option + 0**: Toggle right inspector panel

## Resources

- [Apple Developer Documentation](https://developer.apple.com/documentation/)
- [SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui/)
- [watchOS Development](https://developer.apple.com/watchos/)
- [WatchConnectivity Framework](https://developer.apple.com/documentation/watchconnectivity)

Good luck building! 🎉

