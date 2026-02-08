import Foundation
import WatchKit

class WatchTimerModel: NSObject, ObservableObject {
    @Published var intervalMinutes: Int = 1
    @Published var intervalSeconds: Int = 0
    @Published var isRunning: Bool = false
    @Published var timeRemaining: String = "0:00"
    @Published var buzzCount: Int = 0

    private var timerInterval: Timer?
    private var countdownTimer: Timer?
    private var nextBuzzTime: Date?

    var totalSeconds: Int {
        return intervalMinutes * 60 + intervalSeconds
    }

    func startTimer() {
        guard totalSeconds > 0 else { return }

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

        // Trigger haptic feedback
        WKInterfaceDevice.current().play(.success)

        // Send notification
        sendLocalNotification()
    }

    private func sendLocalNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Buzz!"
        content.body = "Timer #\(buzzCount)"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: "buzz-watch-\(buzzCount)", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Watch notification error: \(error)")
            }
        }
    }

    deinit {
        stopTimer()
    }
}

