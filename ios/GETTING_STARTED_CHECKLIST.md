# Getting Started Checklist

## Pre-Setup Checklist (Do This First!)

### System Requirements
- [ ] Mac with macOS 12 or later
- [ ] At least 5 GB free disk space
- [ ] Reliable internet connection
- [ ] Apple ID (free or paid developer account)

### Installation
- [ ] Download and install Xcode from App Store
  - Go to Mac App Store
  - Search "Xcode"
  - Click "Get" then "Install"
  - Enter Apple ID password
  - **Wait 15-20 minutes for installation**
- [ ] Verify Xcode installation
  ```bash
  xcode-select --install
  xcodebuild -version
  ```
  Should show version number like "Xcode 15.0" or higher

---

## First Time Setup (30 Minutes)

### Open Xcode Project
```bash
cd /Users/rhys/personal-projects/quick-timer/ios
open IntervalBuzzer.xcodeproj
```

- [ ] Xcode opens without errors
- [ ] You see two targets in the left panel:
  - IntervalBuzzer (iPhone)
  - IntervalBuzzerWatch (Apple Watch)

### Configure Code Signing

**For iPhone Target (IntervalBuzzer):**
- [ ] Click "IntervalBuzzer" project in left navigator
- [ ] Select "IntervalBuzzer" target
- [ ] Click "Signing & Capabilities" tab
- [ ] Under "Signing", find the "Team" dropdown
- [ ] Select your Apple ID from dropdown
- [ ] Xcode auto-generates provisioning profile
- [ ] Green checkmark appears (no errors)

**For Watch Target (IntervalBuzzerWatch):**
- [ ] Repeat above steps for "IntervalBuzzerWatch" target
- [ ] Select "IntervalBuzzerWatch" in target dropdown
- [ ] Configure signing the same way

### Build the iPhone App
- [ ] At top of Xcode, select scheme "IntervalBuzzer"
- [ ] Select simulator "iPhone 15"
- [ ] Press **Cmd + B** to build
- [ ] Wait for build to complete (1-2 minutes)
- [ ] ✅ "Build complete!" message appears
- [ ] No red error messages in build log

### Run the iPhone App
- [ ] Press **Cmd + R** (or click ▶️ Play button)
- [ ] Simulator launches
- [ ] iPhone screen appears
- [ ] App starts and shows purple gradient background
- [ ] You see "⏰ Interval Buzzer" title
- [ ] Input fields for Minutes and Seconds appear

### Test iPhone App Features
- [ ] Change minutes value to 2
- [ ] Change seconds value to 30
- [ ] Tap "Start Buzzing" button
- [ ] You hear a buzz sound (from Mac speakers)
- [ ] Buzz count shows "1"
- [ ] Countdown timer appears and counts down
- [ ] Wait 5 seconds to hear another buzz
- [ ] Tap "Stop Timer" to stop

### Build the Watch App
- [ ] At top of Xcode, select scheme "IntervalBuzzerWatch"
- [ ] Select simulator "Apple Watch Series 9 - 45mm"
- [ ] Press **Cmd + B** to build
- [ ] ✅ Build completes without errors

### Run the Watch App
- [ ] Press **Cmd + R**
- [ ] Apple Watch simulator launches (in separate window)
- [ ] Watch screen shows app interface
- [ ] You see compact UI with stepper controls
- [ ] Input fields for minutes and seconds
- [ ] Start/Stop buttons

### Test Watch App Features
- [ ] Tap the up arrow to increase minutes to 1
- [ ] Tap the down arrow to decrease seconds (or set to 30)
- [ ] Tap "Start" button
- [ ] Watch shows buzz count increasing
- [ ] Countdown timer displays and updates
- [ ] Feel haptic feedback (visual in simulator)

### Test Inter-Device Communication
- [ ] Run both iPhone and Watch apps simultaneously
  - Option A: Open 2 Xcode windows side-by-side
  - Option B: One window, switch schemes to run each
- [ ] Start timer on iPhone
- [ ] Watch app should show same state
- [ ] Stop timer on Watch
- [ ] iPhone timer should stop too
- [ ] ✅ Both devices in sync!

---

## Code Review Checklist

### Explore iPhone Code
- [ ] Open `ios/IntervalBuzzer/IntervalBuzzer.swift`
  - Only 10 lines!
  - Entry point of app with @main
- [ ] Open `ios/IntervalBuzzer/ContentView.swift`
  - ~180 lines
  - Build settings and active timer views
  - Read the comments
- [ ] Open `ios/IntervalBuzzer/TimerModel.swift`
  - ~220 lines
  - Core logic (timers, audio, haptics)
  - Read through and understand structure

### Explore Watch Code
- [ ] Open `ios/IntervalBuzzerWatch/ContentView.swift`
  - ~80 lines
  - Compact watch UI
  - Stepper controls
- [ ] Open `ios/IntervalBuzzerWatch/WatchTimerModel.swift`
  - ~120 lines
  - Watch-specific timer logic

### Explore Shared Code
- [ ] Open `ios/SharedKit/WatchConnectivityManager.swift`
  - ~100 lines
  - Device communication
  - WCSessionDelegate implementation

---

## Testing Checklist

### Simulator Testing
- [ ] iPhone app starts without crashes
- [ ] Watch app starts without crashes
- [ ] Input fields accept numeric input
- [ ] Buttons respond to taps
- [ ] Timer starts when requested
- [ ] Countdown updates in real-time
- [ ] Sound buzzes at correct intervals
- [ ] Haptic feedback triggers (visual feedback)
- [ ] Timer stops when requested
- [ ] Notifications appear
- [ ] Watch syncs with iPhone

### Console Checking
- [ ] Press **Cmd + Shift + C** to view console
- [ ] Start timer and watch console
- [ ] No red error messages
- [ ] No crash logs
- [ ] Info messages show timer events

### Edge Cases
- [ ] Set interval to 0 seconds
  - Should show alert "Invalid interval"
- [ ] Set very large interval (999 minutes)
  - Should accept and work correctly
- [ ] Start and stop timer multiple times
  - Should work smoothly each time
- [ ] Set interval while timer running
  - Should not allow changes (fields disabled)

---

## Documentation Review Checklist

- [ ] Read `INDEX.md` (5 min)
  - Overview of whole project
- [ ] Read `QUICK_START.md` (15 min)
  - Step-by-step setup
  - Common issues
- [ ] Read `ARCHITECTURE.md` (20 min)
  - How app works internally
  - Data flow diagrams
- [ ] Skim `README.md` (10 min)
  - Full feature list
  - App Store prep info

---

## Before Next Phase Checklist

### You've Successfully Done If:
- [ ] Xcode installed and working
- [ ] Both apps build without errors
- [ ] Both apps run on simulators
- [ ] iPhone app produces sound
- [ ] Watch app shows proper UI
- [ ] Timer works on both devices
- [ ] Watch syncs with iPhone
- [ ] No errors in console
- [ ] All documentation reviewed

### You're Ready For If:
- [ ] Testing on real devices
- [ ] Customizing the app
- [ ] Preparing for App Store
- [ ] Adding new features

---

## Troubleshooting Quick Reference

### App Won't Build
→ Try: **Cmd + Shift + K** (clean), then **Cmd + B** (rebuild)

### Signing Error
→ Check: Xcode Preferences → Accounts, add Apple ID

### Simulator Won't Start
→ Try: Close all simulators, erase all, restart Xcode

### No Sound in Simulator
→ Check: Mac volume is on, System Prefs → Sound

### Watch Won't Sync
→ Try: Run both apps, ensure both in focus, rebuild

### Code Doesn't Match Folder
→ All files are in place, folders on disk match Xcode

---

## Next Steps After This Checklist

### If Everything Works ✅
1. Congratulations! Your app is running!
2. Next: Explore and customize
3. Then: Test on real devices
4. Finally: Prepare for App Store

### If Something Doesn't Work ❌
1. Note the exact error message
2. Check "QUICK_START.md" troubleshooting
3. Try the suggested solution
4. If still stuck, try rebuilding from scratch

---

## Important Reminders

⚠️ **First build takes 1-2 minutes** - Be patient, especially for watch

⚠️ **Simulator audio uses Mac speakers** - Check Mac volume

⚠️ **Haptics show visual feedback in simulator** - Real haptics on real device

⚠️ **Both apps must run to test sync** - Need iPhone + Watch simulators

⚠️ **Clean build if things act weird** - **Cmd + Shift + K**, then rebuild

---

## Success Indicators

You'll know everything is working when:

✅ iPhone app launches in simulator
✅ Watch app launches in simulator  
✅ You hear buzz sound from Mac speakers
✅ Countdown timer updates smoothly
✅ Both apps can start/stop timers
✅ No errors in console
✅ Apps sync between devices
✅ All documentation makes sense

---

## Final Notes

- **Don't skip Xcode installation** - it's required
- **Follow the checklist in order** - each step builds on previous
- **Ask questions while learning** - review the code
- **Test thoroughly before customizing** - baseline working app is important
- **Keep backups** - before major changes, save a copy

---

**You've got everything you need. You're going to do great! 🎉**

Start with this checklist, then move to QUICK_START.md when you're ready.

