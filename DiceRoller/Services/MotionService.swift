import Foundation
import CoreMotion

class MotionService {
    private let motionManager: CMMotionManager = CMMotionManager()
    private let queue: OperationQueue = {
        let queue = OperationQueue()
        queue.name = "DiceMotionQueue"
        return queue
    }()

    func startUpdates(
        onMotion: @escaping (Double) -> Void,
        onError: @escaping (String) -> Void
    ) {
        if motionManager.isAccelerometerAvailable == false {
            onError("Motion data is not available on this device.")
            return
        }

        motionManager.accelerometerUpdateInterval = 0.08
        motionManager.startAccelerometerUpdates(to: queue) { data, error in
            if error != nil {
                DispatchQueue.main.async {
                    onError("Unable to read motion data.")
                }
                return
            }

            guard let data else {
                return
            }

            let x = data.acceleration.x
            let y = data.acceleration.y
            let z = data.acceleration.z
            let magnitude = sqrt((x * x) + (y * y) + (z * z))

            DispatchQueue.main.async {
                onMotion(magnitude)
            }
        }
    }

    func stopUpdates() {
        motionManager.stopAccelerometerUpdates()
    }
}
