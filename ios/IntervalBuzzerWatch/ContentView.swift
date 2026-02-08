import SwiftUI
import WatchConnectivity

struct ContentView: View {
    @StateObject var watchConnectivity = WatchConnectivityManager.shared
    @StateObject var timerModel = WatchTimerModel()

    var body: some View {
        ZStack {
            Color(red: 0.1, green: 0.1, blue: 0.12).ignoresSafeArea()

            VStack(spacing: 12) {
                if timerModel.isRunning {
                    // Active Timer View
                    VStack(spacing: 8) {
                        Text("\(timerModel.buzzCount)")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.green)

                        Text("Buzzes")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)

                        Text(timerModel.timeRemaining)
                            .font(.system(size: 32, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)

                        Button(action: {
                            timerModel.stopTimer()
                            watchConnectivity.sendMessage(["action": "stop"])
                        }) {
                            Text("Stop")
                                .font(.system(size: 12, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(6)
                        }
                    }
                    .padding(12)
                    .background(Color(red: 0.2, green: 0.2, blue: 0.22))
                    .cornerRadius(10)
                } else {
                    // Settings View
                    VStack(spacing: 12) {
                        Text("Interval Buzzer")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.green)

                        HStack(spacing: 8) {
                            VStack(spacing: 2) {
                                Text("Min")
                                    .font(.system(size: 10))
                                    .foregroundColor(.gray)

                                Stepper("", value: $timerModel.intervalMinutes, in: 0...59)
                                    .labelsHidden()

                                Text("\(timerModel.intervalMinutes)")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.white)
                            }

                            VStack(spacing: 2) {
                                Text("Sec")
                                    .font(.system(size: 10))
                                    .foregroundColor(.gray)

                                Stepper("", value: $timerModel.intervalSeconds, in: 0...59)
                                    .labelsHidden()

                                Text("\(timerModel.intervalSeconds)")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }

                        Button(action: {
                            timerModel.startTimer()
                            watchConnectivity.sendMessage([
                                "action": "start",
                                "minutes": timerModel.intervalMinutes,
                                "seconds": timerModel.intervalSeconds
                            ])
                        }) {
                            Text("Start")
                                .font(.system(size: 12, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(6)
                        }
                    }
                    .padding(12)
                    .background(Color(red: 0.2, green: 0.2, blue: 0.22))
                    .cornerRadius(10)
                }
            }
            .padding(8)
        }
        .onReceive(watchConnectivity.$isPhoneReachable) { isReachable in
            if !isReachable {
                print("iPhone not reachable")
            }
        }
    }
}

#Preview {
    ContentView()
}

