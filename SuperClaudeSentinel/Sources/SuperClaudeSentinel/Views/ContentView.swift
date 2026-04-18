import SwiftUI

struct ContentView: View {
    @State private var monitor = NetworkMonitor()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                StatusCard(isMonitoring: monitor.isMonitoring)

                ThreatList(threats: monitor.threats)

                Spacer()

                Button(monitor.isMonitoring ? "Stop Monitoring" : "Start Monitoring") {
                    if monitor.isMonitoring {
                        monitor.stopMonitoring()
                    } else {
                        monitor.startMonitoring()
                    }
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding()
            .navigationTitle("SuperClaude Sentinel")
        }
        .frame(minWidth: 600, minHeight: 400)
    }
}

struct StatusCard: View {
    let isMonitoring: Bool

    var body: some View {
        HStack {
            Image(systemName: isMonitoring ? "shield.checkered" : "shield.slash")
                .font(.largeTitle)
                .foregroundStyle(isMonitoring ? .green : .gray)

            VStack(alignment: .leading) {
                Text("Network Status")
                    .font(.headline)
                Text(isMonitoring ? "Monitoring Active" : "Monitoring Inactive")
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
    }
}

struct ThreatList: View {
    let threats: [Threat]

    var body: some View {
        List(threats) { threat in
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(colorForSeverity(threat.severity))

                VStack(alignment: .leading) {
                    Text(threat.type.description)
                        .font(.headline)
                    Text(threat.source)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text(threat.severity.description)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(colorForSeverity(threat.severity).opacity(0.2))
                    .clipShape(Capsule())
            }
        }
    }

    private func colorForSeverity(_ severity: ThreatSeverity) -> Color {
        switch severity {
        case .low: return .blue
        case .medium: return .yellow
        case .high: return .orange
        case .critical: return .red
        }
    }
}

extension ThreatSeverity {
    var description: String {
        switch self {
        case .low: return "Low"
        case .medium: return "Medium"
        case .high: return "High"
        case .critical: return "Critical"
        }
    }
}
