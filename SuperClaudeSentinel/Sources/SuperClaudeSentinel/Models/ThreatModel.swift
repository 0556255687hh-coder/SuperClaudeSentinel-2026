import Foundation

enum ThreatType: String, Codable, CaseIterable {
    case ransomware
    case supplyChain
    case aiPowered
    case ddos
    case phishing

    var description: String {
        switch self {
        case .ransomware: return "Ransomware"
        case .supplyChain: return "Supply Chain Attack"
        case .aiPowered: return "AI-Powered Threat"
        case .ddos: return "DDoS Attack"
        case .phishing: return "Phishing"
        }
    }
}

enum ThreatSeverity: Int, Codable, Comparable {
    case low = 1
    case medium = 2
    case high = 3
    case critical = 4

    static func < (lhs: ThreatSeverity, rhs: ThreatSeverity) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

struct Threat: Identifiable, Codable {
    let id: String
    let type: ThreatType
    let severity: ThreatSeverity
    let source: String
    let timestamp: Date
    var mitigated: Bool = false
}
