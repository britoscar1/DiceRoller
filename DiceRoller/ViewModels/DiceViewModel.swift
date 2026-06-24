import Foundation
import Combine

@MainActor
class DiceViewModel: ObservableObject {
    @Published var isRunning: Bool = false
    @Published var diceResult: Int = 1
    @Published var statusText: String = "Stopped"
    @Published var errorMessage: String = ""
    @Published var accelerationText: String = "0.00"
    @Published var history: [DiceRoll] = []

    let motionService: MotionService = MotionService()
    let shakeThreshold: Double = 2.4
    let cooldownSeconds: TimeInterval = 1.0
    var lastRollDate: Date = .distantPast
    var isWaitingForSettle: Bool = false

    func start() {
        if isRunning {
            return
        }

        errorMessage = ""
        statusText = "Running"
        isRunning = true

        motionService.startUpdates { magnitude in
            self.accelerationText = String(format: "%.2f", magnitude)
            self.checkForShake(magnitude: magnitude)
        } onError: { message in
            self.errorMessage = message
            self.statusText = "Stopped"
            self.isRunning = false
        }
    }

    func stop() {
        motionService.stopUpdates()
        isRunning = false
        statusText = "Stopped"
    }

    func reset() {
        diceResult = 1
        history.removeAll()
        accelerationText = "0.00"
        statusText = isRunning ? "Running" : "Stopped"
        errorMessage = ""
        isWaitingForSettle = false
    }

    func demoRoll() {
        rollDice()
        statusText = "Demo roll"
    }

    func checkForShake(magnitude: Double) {
        if magnitude < 1.2 {
            isWaitingForSettle = false
        }

        if isWaitingForSettle {
            return
        }

        let now = Date()
        if now.timeIntervalSince(lastRollDate) < cooldownSeconds {
            return
        }

        if magnitude >= shakeThreshold {
            rollDice()
            lastRollDate = now
            isWaitingForSettle = true
        }
    }

    func rollDice() {
        let newValue = Int.random(in: 1...6)
        diceResult = newValue
        statusText = "Rolled \(newValue)"
        history.insert(DiceRoll(value: newValue, createdAt: Date()), at: 0)

        if history.count > 8 {
            history.removeLast()
        }
    }
}
