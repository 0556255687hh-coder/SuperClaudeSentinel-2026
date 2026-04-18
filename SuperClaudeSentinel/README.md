# SuperClaude Sentinel 2026

Native macOS security monitoring application built with SwiftUI.

## Features
- Real-time network threat monitoring
- Threat classification (Ransomware, Supply Chain, AI-Powered, DDoS, Phishing)
- Severity-based alerting (Low, Medium, High, Critical)
- SwiftUI-based dashboard with live updates

## Architecture
- **Language**: Swift 6.2
- **UI Framework**: SwiftUI 5.0
- **Target**: macOS 14.0+
- **Pattern**: Observable architecture (@Observable)

## Project Structure
```
SuperClaudeSentinel/
├── Sources/SuperClaudeSentinel/
│   ├── SuperClaudeSentinelApp.swift    # App entry point
│   ├── Views/
│   │   └── ContentView.swift           # Main dashboard
│   └── Models/
│       ├── ThreatModel.swift           # Threat data structures
│       └── NetworkMonitor.swift        # Monitoring logic
└── Tests/SuperClaudeSentinelTests/     # Unit tests (XCTest)
```

## Testing Strategy
Unit tests are provided for:
- Threat model initialization and validation
- Threat severity ordering
- Network monitor state management

**Note**: Swift Package Manager has limitations with XCTest. For full test execution, open in Xcode:
```bash
open Package.swift
# Then: Cmd+U to run tests
```

## Building
```bash
swift build
```

## Running
```bash
swift run SuperClaudeSentinel
```

## Development Notes
- Uses @Observable macro for reactive state management
- Immutable data structures (Threat is value type)
- Follows Apple 2026 SwiftUI guidelines
- Sandboxed execution ready

## Future Enhancements
- Network.framework integration for real packet capture
- Core Data persistence layer
- Threat intelligence feed integration (MISP, AlienVault OTX)
- Export capabilities (PDF, CSV)
- Keychain integration for credentials
