<script setup>
import { ref, computed, onUnmounted } from 'vue'

const intervalMinutes = ref(1)
const intervalSeconds = ref(0)
const isRunning = ref(false)
const nextBuzzTime = ref(null)
const timeRemaining = ref(null)
const buzzCount = ref(0)

let intervalId = null
let countdownId = null
let audioContext = null

// Create audio context for buzz sound
const initAudio = () => {
  if (!audioContext) {
    audioContext = new (window.AudioContext || window.webkitAudioContext)()
  }
}

// Play a buzz sound
const playBuzzSound = () => {
  initAudio()

  const oscillator = audioContext.createOscillator()
  const gainNode = audioContext.createGain()

  oscillator.connect(gainNode)
  gainNode.connect(audioContext.destination)

  oscillator.frequency.value = 400
  oscillator.type = 'square'

  gainNode.gain.setValueAtTime(0.3, audioContext.currentTime)
  gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 0.5)

  oscillator.start(audioContext.currentTime)
  oscillator.stop(audioContext.currentTime + 0.5)
}

// Vibrate if supported
const vibrate = () => {
  if ('vibrate' in navigator) {
    navigator.vibrate([200, 100, 200, 100, 200])
  }
}

// Execute buzz
const buzz = () => {
  buzzCount.value++
  playBuzzSound()
  vibrate()

  // Show notification if permitted
  if (Notification.permission === 'granted') {
    new Notification('Buzz!', {
      body: `Timer #${buzzCount.value} - Next buzz in ${totalSeconds.value} seconds`,
      icon: '/favicon.ico',
      tag: 'interval-buzz'
    })
  }
}

const totalSeconds = computed(() => {
  return intervalMinutes.value * 60 + intervalSeconds.value
})

const updateCountdown = () => {
  if (!nextBuzzTime.value) return

  const now = Date.now()
  const remaining = Math.max(0, Math.ceil((nextBuzzTime.value - now) / 1000))

  const mins = Math.floor(remaining / 60)
  const secs = remaining % 60
  timeRemaining.value = `${mins}:${secs.toString().padStart(2, '0')}`
}

const startTimer = async () => {
  if (totalSeconds.value <= 0) {
    alert('Please set an interval greater than 0 seconds')
    return
  }

  // Request notification permission
  if (Notification.permission === 'default') {
    await Notification.requestPermission()
  }

  isRunning.value = true
  buzzCount.value = 0

  // Initial buzz
  buzz()

  // Set next buzz time
  nextBuzzTime.value = Date.now() + (totalSeconds.value * 1000)

  // Start countdown display
  countdownId = setInterval(updateCountdown, 100)

  // Set interval for recurring buzzes
  intervalId = setInterval(() => {
    buzz()
    nextBuzzTime.value = Date.now() + (totalSeconds.value * 1000)
  }, totalSeconds.value * 1000)
}

const stopTimer = () => {
  isRunning.value = false

  if (intervalId) {
    clearInterval(intervalId)
    intervalId = null
  }

  if (countdownId) {
    clearInterval(countdownId)
    countdownId = null
  }

  nextBuzzTime.value = null
  timeRemaining.value = null
}

// Cleanup on unmount
onUnmounted(() => {
  stopTimer()
})
</script>

<template>
  <div class="app-container">
    <header>
      <h1>⏰ Interval Buzzer</h1>
      <p class="subtitle">Get buzzed at regular intervals</p>
    </header>

    <main>
      <div class="timer-card">
        <div v-if="!isRunning" class="settings">
          <h2>Set Interval</h2>

          <div class="input-group">
            <div class="input-field">
              <label for="minutes">Minutes</label>
              <input
                id="minutes"
                v-model.number="intervalMinutes"
                type="number"
                min="0"
                max="999"
                :disabled="isRunning"
              />
            </div>

            <div class="input-field">
              <label for="seconds">Seconds</label>
              <input
                id="seconds"
                v-model.number="intervalSeconds"
                type="number"
                min="0"
                max="59"
                :disabled="isRunning"
              />
            </div>
          </div>

          <p class="total-time">
            Total: {{ totalSeconds }} second{{ totalSeconds !== 1 ? 's' : '' }}
          </p>

          <button
            class="btn btn-start"
            @click="startTimer"
          >
            Start Buzzing
          </button>
        </div>

        <div v-else class="active-timer">
          <div class="buzz-count">
            <span class="count-number">{{ buzzCount }}</span>
            <span class="count-label">Buzz{{ buzzCount !== 1 ? 'es' : '' }}</span>
          </div>

          <div class="countdown">
            <p class="countdown-label">Next buzz in:</p>
            <p class="countdown-time">{{ timeRemaining }}</p>
          </div>

          <div class="interval-display">
            Buzzing every {{ intervalMinutes }}m {{ intervalSeconds }}s
          </div>

          <button
            class="btn btn-stop"
            @click="stopTimer"
          >
            Stop Timer
          </button>
        </div>
      </div>

      <div class="info-card">
        <h3>ℹ️ How it works</h3>
        <ul>
          <li>Set your desired interval (minutes and seconds)</li>
          <li>Click "Start Buzzing" to begin</li>
          <li>You'll get a sound buzz and vibration (on mobile) at each interval</li>
          <li>Browser notifications will also appear if you grant permission</li>
          <li>The timer runs indefinitely until you stop it</li>
        </ul>
      </div>
    </main>
  </div>
</template>

<style scoped>
.app-container {
  max-width: 600px;
  margin: 0 auto;
  padding: 2rem 1rem;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

header {
  text-align: center;
  margin-bottom: 3rem;
}

h1 {
  font-size: 2.5rem;
  margin-bottom: 0.5rem;
  color: #42b983;
}

.subtitle {
  color: #FFF;
  font-size: 1.1rem;
}

.timer-card {
  background: white;
  border-radius: 16px;
  padding: 2rem;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  margin-bottom: 2rem;
}

.settings h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}

.input-group {
  display: flex;
  gap: 1rem;
  margin-bottom: 1rem;
}

.input-field {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.input-field label {
  font-weight: 600;
  margin-bottom: 0.5rem;
  color: #555;
}

.input-field input {
  padding: 0.75rem;
  font-size: 1.5rem;
  border: 2px solid #ddd;
  border-radius: 8px;
  text-align: center;
  transition: border-color 0.3s;
}

.input-field input:focus {
  outline: none;
  border-color: #42b983;
}

.input-field input:disabled {
  background: #f5f5f5;
  cursor: not-allowed;
}

.total-time {
  text-align: center;
  color: #666;
  margin-bottom: 1.5rem;
  font-size: 1.1rem;
}

.btn {
  width: 100%;
  padding: 1rem 2rem;
  font-size: 1.2rem;
  font-weight: 600;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
}

.btn-start {
  background: #42b983;
  color: white;
}

.btn-start:hover {
  background: #359268;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(66, 185, 131, 0.4);
}

.btn-stop {
  background: #e74c3c;
  color: white;
}

.btn-stop:hover {
  background: #c0392b;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(231, 76, 60, 0.4);
}

.active-timer {
  text-align: center;
}

.buzz-count {
  margin-bottom: 2rem;
}

.count-number {
  display: block;
  font-size: 4rem;
  font-weight: bold;
  color: #42b983;
  line-height: 1;
}

.count-label {
  display: block;
  font-size: 1.2rem;
  color: #666;
  margin-top: 0.5rem;
}

.countdown {
  margin-bottom: 2rem;
  padding: 1.5rem;
  background: #f8f9fa;
  border-radius: 12px;
}

.countdown-label {
  font-size: 1rem;
  color: #666;
  margin-bottom: 0.5rem;
}

.countdown-time {
  font-size: 3rem;
  font-weight: bold;
  color: #333;
  font-family: 'Courier New', monospace;
}

.interval-display {
  color: #666;
  margin-bottom: 2rem;
  font-size: 1.1rem;
}

.info-card {
  background: #f8f9fa;
  border-radius: 12px;
  padding: 1.5rem;
}

.info-card h3 {
  margin-bottom: 1rem;
  color: #333;
}

.info-card ul {
  list-style-position: inside;
  color: #555;
  line-height: 1.8;
}

.info-card li {
  margin-bottom: 0.5rem;
}

@media (max-width: 640px) {
  h1 {
    font-size: 2rem;
  }

  .timer-card {
    padding: 1.5rem;
  }

  .count-number {
    font-size: 3rem;
  }

  .countdown-time {
    font-size: 2.5rem;
  }
}
</style>
