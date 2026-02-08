import Foundation
import AVFoundation
import UIKit

class TimerModel: NSObject, ObservableObject {
    @Published var intervalMinutes: Int = 1
    @Published var intervalSeconds: Int = 0
    @Published var isRunning: Bool = false
    @Published var timeRemaining: String = "0:00"
    @Published var buzzCount: Int = 0

    private var audioEngine: AVAudioEngine?
    private var oscillator: AVAudioSourceNode?
    private var timerInterval: Timer?
    private var countdownTimer: Timer?
    private var nextBuzzTime: Date?

    var totalSeconds: Int {
        return intervalMinutes * 60 + intervalSeconds
    }

    override init() {
        super.init()
        setupAudio()
    }

    // MARK: - Audio Setup

    private func setupAudio() {
        audioEngine = AVAudioEngine()
        let audioSession = AVAudioSession.sharedInstance()

        do {
            try audioSession.setCategory(.playback, mode: .default, options: [.duckOthers])
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            print("Audio session setup failed: \(error)")
        }
    }

    // MARK: - Sound Generation

    private func playBuzzSound() {
        let audioSession = AVAudioSession.sharedInstance()

        do {
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)

            // Create audio engine components
            let engine = AVAudioEngine()
            let mainMixer = engine.mainMixerNode

            // Create oscillator node for square wave
            let sourceNode = AVAudioSourceNode { _, _, frameCount, audioBufferList -> OSStatus in
                let ablPointer = UnsafeMutableAudioBufferListPointer(audioBufferList)
                var frequency: Float = 400.0
                var sampleRate = Float(engine.inputNode.outputFormat(forBus: 0)?.sampleRate ?? 44100)
                var phase: Float = 0.0
                let TWO_PI = Float.pi * 2

                for frame in 0..<Int(frameCount) {
                    phase += (frequency / sampleRate) * TWO_PI
                    if phase > TWO_PI {
                        phase -= TWO_PI
                    }

                    let value = phase < Float.pi ? Float(0.3) : Float(-0.3)

                    for buffer in ablPointer {
                        let buf = UnsafeMutableBufferPointer<Float>(buffer)
                        buf[frame] = value
                    }
                }
                return noErr
            }

            engine.attach(sourceNode)
            engine.connect(sourceNode, to: mainMixer, format: engine.outputNode.outputFormat(forBus: 0))

            try engine.start()
            sourceNode.bus.setVolume(0.3)

            // Play for 0.5 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                try? engine.stop()
            }
        } catch {
            print("Audio playback error: \(error)")
        }
    }

    // MARK: - Haptic Feedback

    private func triggerHapticFeedback() {
        let hapticPatterns = [
            UIImpactFeedbackGenerator.FeedbackStyle.medium,
            UIImpactFeedbackGenerator.FeedbackStyle.medium
        ]

        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            generator.impactOccurred()
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            generator.impactOccurred()
        }
    }

    // MARK: - Timer Control

    func startTimer() {
        guard totalSeconds > 0 else {
            print("Invalid interval")
            return
        }

        isRunning = true
        buzzCount = 0

        // Initial buzz
        buzz()

        // Set next buzz time
        nextBuzzTime = Date().addingTimeInterval(TimeInterval(totalSeconds))

        // Start countdown timer
        startCountdown()

        // Start interval timer for recurring buzzes
        timerInterval = Timer.scheduledTimer(withTimeInterval: TimeInterval(totalSeconds), repeats: true) { [weak self] _ in
            self?.buzz()
            self?.nextBuzzTime = Date().addingTimeInterval(TimeInterval(self?.totalSeconds ?? 60))
        }
    }

    func stopTimer() {
        isRunning = false

        if let timerInterval = timerInterval {
            timerInterval.invalidate()
            self.timerInterval = nil
        }

        if let countdownTimer = countdownTimer {
            countdownTimer.invalidate()
            self.countdownTimer = nil
        }

        nextBuzzTime = nil
        timeRemaining = "0:00"
    }

    private func startCountdown() {
        countdownTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.updateCountdown()
        }
    }

    private func updateCountdown() {
        guard let nextBuzzTime = nextBuzzTime else { return }

        let remaining = max(0, Int(ceil(nextBuzzTime.timeIntervalSinceNow)))
        let mins = remaining / 60
        let secs = remaining % 60

        timeRemaining = "\(mins):\(String(format: "%02d", secs))"
    }

    private func buzz() {
        buzzCount += 1
        playBuzzSound()
        triggerHapticFeedback()

        // Send local notification
        sendLocalNotification()
    }

    private func sendLocalNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Buzz!"
        content.body = "Timer #\(buzzCount) - Next buzz in \(totalSeconds) seconds"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: "buzz-\(buzzCount)", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Notification error: \(error)")
            }
        }
    }

    deinit {
        stopTimer()
    }
}

