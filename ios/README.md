# Interval Buzzer - Native iOS & Apple Watch App

This is a native Swift implementation of the Interval Buzzer app with full Apple Watch support.

## Project Structure

```
ios/
├── IntervalBuzzer/                    # iPhone app
│   ├── IntervalBuzzer.swift          # Main app entry point
│   ├── ContentView.swift              # Main UI
│   ├── TimerModel.swift               # Timer logic & audio
│   └── Assets.xcassets                # App assets
│
├── IntervalBuzzerWatch/              # Apple Watch app
│   ├── IntervalBuzzerWatch.swift     # Watch app entry point
│   ├── ContentView.swift              # Watch UI
│   └── WatchTimerModel.swift          # Watch timer logic
│
├── SharedKit/                         # Shared code
│   └── WatchConnectivityManager.swift # iPhone ↔ Watch communication
│
└── IntervalBuzzer.xcodeproj/         # Xcode project file
    └── project.pbxproj                # Build configuration
```

## Getting Started

### Prerequisites
- macOS 12 or later
- Xcode 14 or later
- iOS 16.0+ or watchOS 9.0+

### Installation & Setup

1. **Open the Xcode Project**
   ```bash
   cd /Users/rhys/personal-projects/quick-timer/ios
   open IntervalBuzzer.xcodeproj
   ```

2. **Select Team & Signing**
   - In Xcode, select the IntervalBuzzer project in the navigator
   - For each target (IntervalBuzzer and IntervalBuzzerWatch):
     - Select the target
     - Go to "Signing & Capabilities" tab
     - Select your team from the dropdown
     - Let Xcode auto-manage signing

3. **Build & Run on iPhone Simulator**
   - Select "IntervalBuzzer" scheme at the top
   - Choose an iPhone simulator (e.g., iPhone 15)
   - Press Cmd+R to build and run

4. **Build & Run on Apple Watch Simulator**
   - Select "IntervalBuzzerWatch" scheme
   - Choose a Watch simulator (e.g., Apple Watch Series 9)
   - Press Cmd+R to build and run
   - For best experience, also run the iPhone app simultaneously

## Features

### iPhone App
- 🎨 Beautiful gradient UI matching the web version
- ⏱️ Custom interval timer (minutes and seconds)
- 🔊 Square wave buzz sound (400 Hz)
- 📳 Haptic feedback (vibrations)
- 🔔 Local notifications
- 📊 Buzz counter
- ⏰ Real-time countdown

### Apple Watch App
- ⌚ Compact watch-optimized interface
- 🎯 Quick stepper controls for setting interval
- 📊 Real-time buzz count display
- 🔔 Watch haptic feedback (different from iPhone)
- 🔗 Synced with iPhone app via WatchConnectivity
- 🎨 Dark theme for watch

### Inter-Device Communication
- Messages sync between iPhone and Watch
- Start/Stop actions on Watch control iPhone timer
- Real-time countdown display on both devices

## Technical Details

### Audio Implementation
The app uses AVAudioEngine to generate a square wave at 400 Hz with a 0.5-second duration.

```swift
// The oscillator creates a square wave that toggles between +0.3 and -0.3
// Frequency: 400 Hz (perceived as a low buzz)
// Duration: 0.5 seconds with exponential fade
```

### Haptic Feedback
- **iPhone**: Uses UIImpactFeedbackGenerator with medium intensity
  - Three successive haptics for noticeable feedback
  
- **Apple Watch**: Uses WKInterfaceDevice haptic patterns
  - Built-in success haptic pattern

### Watch Connectivity
The `WatchConnectivityManager` handles:
- Activation and session management
- Message passing between devices
- Automatic reconnection if connection drops
- Message reachability checking

## Building for Distribution

### Create App ID in Apple Developer Portal
1. Go to [developer.apple.com](https://developer.apple.com)
2. Create App IDs for both iPhone and Watch apps
3. Enable required capabilities:
   - Push Notifications
   - Background Modes (if needed)
   - WatchKit (for Watch app)

### Code Signing
1. Create provisioning profiles for both targets
2. In Xcode, assign provisioning profiles under "Signing & Capabilities"
3. Ensure bundle identifiers match your App IDs

### Build for App Store
```bash
# Archive the app
xcodebuild -scheme IntervalBuzzer -configuration Release -archivePath ./build/IntervalBuzzer.xcarchive archive

# Export for App Store
xcodebuild -exportArchive -archivePath ./build/IntervalBuzzer.xcarchive -exportOptionsPlist ExportOptions.plist -exportPath ./build
```

## Troubleshooting

### Watch App Not Showing on iPhone
- Ensure both targets are selected in scheme
- Clean build folder (Cmd+Shift+K)
- Rebuild project (Cmd+B)

### No Haptic Feedback on Watch
- Haptics require a physical watch or newer simulator
- Check that WatchKit framework is linked

### Communication Issues Between Devices
- Both apps must be running
- iPhone must be physically connected to the watch
- Check WatchConnectivityManager logs in console

### Audio Not Playing
- Check AVAudioSession category is set to `.playback`
- Ensure device volume is not muted
- Check device audio output routing

## Next Steps

1. **Customize App Icon**: Replace Assets.xcassets with your icon
2. **Add App Store Information**: Create app listing on App Store Connect
3. **Testing**: Test on physical devices for best experience
4. **Distribution**: Submit to App Store for review

## Support

For issues with:
- **Swift/SwiftUI**: Check [Swift Documentation](https://developer.apple.com/documentation/swift)
- **watchOS**: Check [watchOS Developer Guide](https://developer.apple.com/watchos/)
- **Audio**: See [AVFoundation Documentation](https://developer.apple.com/documentation/avfoundation)

## License

Same as the original web app.

