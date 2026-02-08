import SwiftUI
import AVFoundation

struct ContentView: View {
    @StateObject var timerModel = TimerModel()

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.4, green: 0.49, blue: 0.92),
                    Color(red: 0.46, green: 0.29, blue: 0.64)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                // Header
                VStack(spacing: 8) {
                    Text("⏰ Interval Buzzer")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.green)

                    Text("Get buzzed at regular intervals")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
                .padding(.top, 20)

                if timerModel.isRunning {
                    // Active Timer View
                    VStack(spacing: 20) {
                        // Buzz Count
                        VStack(spacing: 4) {
                            Text("\(timerModel.buzzCount)")
                                .font(.system(size: 64, weight: .bold))
                                .foregroundColor(.green)

                            Text("Buzz\(timerModel.buzzCount != 1 ? "es" : "")")
                                .font(.system(size: 18))
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 20)

                        // Countdown
                        VStack(spacing: 8) {
                            Text("Next buzz in:")
                                .font(.system(size: 16))
                                .foregroundColor(.gray)

                            Text(timerModel.timeRemaining)
                                .font(.system(size: 56, weight: .bold, design: .monospaced))
                                .foregroundColor(.black)
                        }
                        .padding(20)
                        .background(Color(red: 0.97, green: 0.98, blue: 0.99))
                        .cornerRadius(12)

                        // Interval Display
                        Text("Buzzing every \(timerModel.intervalMinutes)m \(timerModel.intervalSeconds)s")
                            .font(.system(size: 18))
                            .foregroundColor(.gray)

                        // Stop Button
                        Button(action: timerModel.stopTimer) {
                            Text("Stop Timer")
                                .font(.system(size: 18, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color(red: 0.906, green: 0.298, blue: 0.235))
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding(24)
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(radius: 4)
                    .padding(.horizontal)
                } else {
                    // Settings View
                    VStack(spacing: 20) {
                        Text("Set Interval")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.black)

                        // Input Group
                        HStack(spacing: 16) {
                            VStack(spacing: 8) {
                                Text("Minutes")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)

                                TextField("0", value: $timerModel.intervalMinutes, format: .number)
                                    .font(.system(size: 32, weight: .semibold, design: .default))
                                    .textFieldStyle(.roundedBorder)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.center)
                            }

                            VStack(spacing: 8) {
                                Text("Seconds")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)

                                TextField("0", value: $timerModel.intervalSeconds, format: .number)
                                    .font(.system(size: 32, weight: .semibold, design: .default))
                                    .textFieldStyle(.roundedBorder)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.center)
                            }
                        }

                        // Total Time
                        Text("Total: \(timerModel.totalSeconds) second\(timerModel.totalSeconds != 1 ? "s" : "")")
                            .font(.system(size: 16))
                            .foregroundColor(.gray)

                        // Start Button
                        Button(action: timerModel.startTimer) {
                            Text("Start Buzzing")
                                .font(.system(size: 18, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color(red: 0.259, green: 0.725, blue: 0.514))
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding(24)
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(radius: 4)
                    .padding(.horizontal)
                }

                // Info Card
                VStack(alignment: .leading, spacing: 12) {
                    Text("ℹ️ How it works")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("• Set your desired interval (minutes and seconds)")
                        Text("• Tap 'Start Buzzing' to begin")
                        Text("• You'll get haptic feedback at each interval")
                        Text("• Browser notifications will also appear if you grant permission")
                        Text("• The timer runs indefinitely until you stop it")
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                }
                .padding(16)
                .background(Color(red: 0.97, green: 0.98, blue: 0.99))
                .cornerRadius(12)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.vertical)
        }
    }
}

#Preview {
    ContentView()
}

