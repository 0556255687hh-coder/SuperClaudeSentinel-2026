import XCTest
@testable import SuperClaudeSentinel

final class NetworkMonitorTests: XCTestCase {
    func testMonitorInitialization() {
        let monitor = NetworkMonitor()
        XCTAssertFalse(monitor.isMonitoring)
        XCTAssertTrue(monitor.threats.isEmpty)
    }

    func testStartMonitoring() {
        let monitor = NetworkMonitor()
        monitor.startMonitoring()
        XCTAssertTrue(monitor.isMonitoring)
    }

    func testStopMonitoring() {
        let monitor = NetworkMonitor()
        monitor.startMonitoring()
        monitor.stopMonitoring()
        XCTAssertFalse(monitor.isMonitoring)
    }
}
