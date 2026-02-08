# Architecture Overview

## App Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                    INTERVAL BUZZER APP                      │
└─────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────┐
│                    iPhone App Layer                          │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ ContentView.swift                                      │ │
│  │ - Settings UI (input minutes/seconds)                  │ │
│  │ - Active Timer UI (countdown, buzz count)              │ │
│  │ - State binding to TimerModel                          │ │
│  └────────────────────────────────────────────────────────┘ │
│                          ↓↑                                  │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ TimerModel.swift (@StateObject)                        │ │
│  │ - Timer scheduling (setInterval)                       │ │
│  │ - Audio generation (AVAudioEngine)                     │ │
│  │ - Haptic feedback (UIImpactFeedbackGenerator)          │ │
│  │ - Notifications (UNUserNotification)                   │ │
│  │ - State management (@Published properties)             │ │
│  └────────────────────────────────────────────────────────┘ │
│                          ↓↑                                  │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ WatchConnectivityManager.swift                         │ │
│  │ - Sends messages to Watch                              │ │
│  │ - Receives messages from Watch                         │ │
│  │ - Manages WCSession                                    │ │
│  └────────────────────────────────────────────────────────┘ │
│                          ↓↑ (WatchConnectivity)             │
└──────────────────────────────────────────────────────────────┘
                           ↓↑
┌──────────────────────────────────────────────────────────────┐
│                    Apple Watch App Layer                     │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ ContentView.swift (Watch)                              │ │
│  │ - Compact UI for 40-41mm screen                        │ │
│  │ - Stepper controls for time input                      │ │
│  │ - Start/Stop buttons                                   │ │
│  └────────────────────────────────────────────────────────┘ │
│                          ↓↑                                  │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ WatchTimerModel.swift                                  │ │
│  │ - Timer scheduling                                     │ │
│  │ - Haptic feedback (WKInterfaceDevice)                  │ │
│  │ - Watch notifications                                  │ │
│  │ - State management                                     │ │
│  └────────────────────────────────────────────────────────┘ │
│                          ↓↑                                  │
│  ┌────────────────────────────────────────────────────────┐ │
│  │ WatchConnectivityManager.swift                         │ │
│  │ - Same as iPhone, handles messaging                    │ │
│  └────────────────────────────────────────────────────────┘ │
└──────────────────────────────────────────────────────────────┘


## Data Flow

### Starting a Timer on iPhone
1. User enters minutes/seconds in ContentView
2. Taps "Start Buzzing" button
3. ContentView calls timerModel.startTimer()
4. TimerModel:
   - Creates main Timer for intervals
   - Creates countdown Timer for display
   - Sends initial buzz immediately
   - Sends start message to Watch via WatchConnectivityManager
5. Watch receives message and starts its own timer

### When Interval Elapsed
1. Main Timer fires in TimerModel
2. TimerModel.buzz() executes:
   - Increments buzzCount
   - Plays audio via AVAudioEngine
   - Triggers haptic feedback
   - Sends notification
   - Updates nextBuzzTime
3. Countdown Timer updates display every 0.1s
4. UI updates automatically via @Published properties

### Stopping Timer on Watch
1. User taps "Stop" on Watch
2. WatchTimerModel.stopTimer() called
3. WatchConnectivityManager sends stop message to iPhone
4. iPhone's TimerModel receives message and stops
5. Both devices stop timers and clear state

## State Management

### iPhone State Properties (TimerModel)
```
@Published var intervalMinutes: Int
@Published var intervalSeconds: Int
@Published var isRunning: Bool
@Published var timeRemaining: String
@Published var buzzCount: Int
```

### Watch State Properties (WatchTimerModel)
```
@Published var intervalMinutes: Int
@Published var intervalSeconds: Int
@Published var isRunning: Bool
@Published var timeRemaining: String
@Published var buzzCount: Int
```

Both maintain independent state but sync via WatchConnectivityManager.

## Key Components

### AVAudioEngine (iPhone)
```
Source Node → Mixer Node → Output
     ↓
Oscillator generates 400 Hz square wave
```

### Haptic Feedback
- iPhone: UIImpactFeedbackGenerator (UIKit)
- Watch: WKInterfaceDevice.play(.success)

### Timers
1. **Interval Timer**: Fires every N seconds (user-defined)
2. **Countdown Timer**: Updates every 0.1s for smooth display
3. **Notification Timer**: Schedules local notifications

### Communication
```
iPhone WatchConnectivityManager ←→ WCSession ←→ Watch WatchConnectivityManager
```

Messages Format:
```swift
// Start timer
["action": "start", "minutes": 1, "seconds": 30]

// Stop timer
["action": "stop"]

// Status update
["buzzCount": 5, "timeRemaining": "1:23"]
```

## Thread Safety

- All UI updates happen on MainThread (@MainActor)
- Timers use DispatchQueue.main for updates
- WatchConnectivity messages dispatched to main queue
- Audio processing happens on background thread

## Resource Management

### Memory
- TimerModel stored as @StateObject (1 instance per view)
- Timers invalidated and nil'd on dealloc
- Audio session managed properly

### Battery (Watch)
- Countdown timer updates every 0.1s (efficient)
- WatchConnectivity optimized for low power
- No background processing when timer stopped

### CPU
- Oscillator calculation optimized in audio node
- UI updates coalesced by SwiftUI
- Message batching between devices

## Error Handling

### Audio Errors
- Try-catch in setupAudio() and playBuzzSound()
- Falls back gracefully if audio unavailable

### Watch Connectivity
- Session validation before sending messages
- Error handlers log failures
- Automatic reconnection on reachability change

### Notifications
- Permission check before requesting
- Graceful degradation if denied

## Future Enhancement Ideas

1. **Presets**: Save favorite intervals
2. **Background Execution**: Continue buzzing with screen off
3. **Custom Sounds**: Let user choose buzz sound
4. **Complications**: Watch face complications
5. **Siri Shortcuts**: Voice control
6. **Share Sessions**: Multiple users
7. **Statistics**: Track buzzing patterns
8. **Cloud Sync**: iCloud backup

---

This architecture is clean, maintainable, and follows Apple's best practices! 🎉

