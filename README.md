# Interval Buzzer App ⏰

A Vue 3 application that buzzes you at specified intervals indefinitely.

## Features

- ⏱️ Set custom intervals (minutes and seconds)
- 🔊 Sound notifications (buzz sound)
- 📳 Vibration support (on mobile devices)
- 🔔 Browser notifications
- 📊 Tracks number of buzzes
- ⏰ Countdown timer to next buzz
- 🎨 Beautiful, modern UI

## Node Version Requirement

**Important:** This app requires Node.js version 14 or higher.

Your current Node version is: **v12.22.12**

### How to upgrade Node.js:

#### Using nvm (recommended):
```bash
# Install nvm if you don't have it
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Install and use Node 18 (LTS)
nvm install 18
nvm use 18
```

#### Using Homebrew (macOS):
```bash
brew install node@18
```

#### Or download from nodejs.org:
Visit https://nodejs.org/ and download the LTS version.

## Installation & Setup

Once you have Node 14+:

```bash
# Install dependencies
npm install

# Start the development server
npm run dev
```

The app will be available at `http://localhost:5173`

## How to Use

1. **Set Your Interval**: Enter the desired minutes and seconds for your buzz interval
2. **Start Buzzing**: Click the "Start Buzzing" button
3. **Grant Permissions**: Allow notifications when prompted (optional but recommended)
4. **Get Buzzed**: The app will buzz you with:
   - A sound notification
   - Vibration (on mobile devices)
   - Browser notification (if permitted)
5. **Stop When Done**: Click "Stop Timer" to end the buzzing

## Use Cases

- Pomodoro timer notifications
- Reminder to take breaks
- Interval training workouts
- Periodic check-ins
- Focus session reminders
- Hydration reminders

## Technical Details

Built with:
- Vue 3 (Composition API)
- Vite 4
- Web Audio API for sound
- Vibration API for haptic feedback
- Notifications API for browser alerts

## Browser Compatibility

Works best in modern browsers (Chrome, Firefox, Safari, Edge) with support for:
- Web Audio API
- Notifications API
- Vibration API (mobile browsers)

