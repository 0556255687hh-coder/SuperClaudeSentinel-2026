import Foundation
import Observation

@Observable
final class NetworkMonitor {
    private(set) var isMonitoring = false
    private(set) var threats: [Threat] = []

    func startMonitoring() {
        isMonitoring = true
    }

    func stopMonitoring() {
        isMonitoring = false
    }

    func addThreat(_ threat: Threat) {
        threats.append(threat)
    }
}
