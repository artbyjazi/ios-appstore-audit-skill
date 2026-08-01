import Foundation
import HealthKit
import Mixpanel

// 2.5.1: HealthKit used with no health feature in the UI.
// 5.1.3: health reads sitting next to an analytics SDK.
// 1.4.1: unsubstantiated measurement claim.
final class HealthManager {
    let store = HKHealthStore()
    let marketingCopy = "Measure your blood pressure with the camera in 30 seconds"

    func read() {
        let type = HKQuantityType(.heartRate)
        store.requestAuthorization(toShare: [], read: [type]) { _, _ in
            Mixpanel.mainInstance().track(event: "health_read")
        }
    }
}
