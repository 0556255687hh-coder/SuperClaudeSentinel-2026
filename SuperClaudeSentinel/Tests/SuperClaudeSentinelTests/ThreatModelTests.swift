import XCTest
@testable import SuperClaudeSentinel

final class ThreatModelTests: XCTestCase {
    func testThreatInitialization() {
        let threat = Threat(
            id: "T001",
            type: .ransomware,
            severity: .high,
            source: "192.168.1.100",
            timestamp: Date()
        )

        XCTAssertEqual(threat.id, "T001")
        XCTAssertEqual(threat.type, .ransomware)
        XCTAssertEqual(threat.severity, .high)
    }

    func testThreatSeverityOrdering() {
        XCTAssertTrue(ThreatSeverity.critical > .high)
        XCTAssertTrue(ThreatSeverity.high > .medium)
        XCTAssertTrue(ThreatSeverity.medium > .low)
    }

    func testThreatTypeDescription() {
        XCTAssertEqual(ThreatType.ransomware.description, "Ransomware")
        XCTAssertEqual(ThreatType.supplyChain.description, "Supply Chain Attack")
    }
}
