import Foundation
import WatchConnectivity

class WatchConnectivityManager: NSObject, ObservableObject, WCSessionDelegate {
    static let shared = WatchConnectivityManager()

    @Published var isPhoneReachable = false
    @Published var receivedMessage: [String: Any]?

    private var session: WCSession?

    override init() {
        super.init()
        setupWatchConnectivity()
    }

    private func setupWatchConnectivity() {
        if WCSession.isSupported() {
            session = WCSession.default
            session?.delegate = self
            session?.activate()
            isPhoneReachable = session?.isReachable ?? false
        }
    }

    // MARK: - WCSessionDelegate Methods

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        print("Watch connectivity activated: \(activationState.rawValue)")
    }

    func sessionDidBecomeInactive(_ session: WCSession) {
        print("Watch session became inactive")
    }

    func sessionDidDeactivate(_ session: WCSession) {
        print("Watch session deactivated")
        DispatchQueue.main.async {
            self.session?.activate()
        }
    }

    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        DispatchQueue.main.async {
            self.receivedMessage = message
            print("Received message: \(message)")
        }
    }

    func session(_ session: WCSession, didReceiveMessage message: [String : Any], replyHandler: @escaping ([String : Any]) -> Void) {
        DispatchQueue.main.async {
            self.receivedMessage = message
            print("Received message with reply handler: \(message)")
        }
        replyHandler(["status": "received"])
    }

    func sessionReachabilityDidChange(_ session: WCSession) {
        DispatchQueue.main.async {
            self.isPhoneReachable = session.isReachable
            print("Phone reachable: \(self.isPhoneReachable)")
        }
    }

    // MARK: - Send Messages

    func sendMessage(_ message: [String: Any]) {
        guard let session = session, session.activationState == .activated else {
            print("Session not activated")
            return
        }

        if session.isReachable {
            session.sendMessage(message, replyHandler: { reply in
                print("Message sent successfully: \(reply)")
            }, errorHandler: { error in
                print("Error sending message: \(error.localizedDescription)")
            })
        }
    }

    func sendMessageBackground(_ message: [String: Any]) {
        guard let session = session, session.activationState == .activated else {
            print("Session not activated")
            return
        }

        session.transferUserInfo(message)
    }
}

