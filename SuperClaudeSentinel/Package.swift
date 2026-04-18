// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SuperClaudeSentinel",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "SuperClaudeSentinel", targets: ["SuperClaudeSentinel"])
    ],
    targets: [
        .target(
            name: "SuperClaudeSentinel",
            path: "Sources/SuperClaudeSentinel"
        ),
        .testTarget(
            name: "SuperClaudeSentinelTests",
            dependencies: ["SuperClaudeSentinel"],
            path: "Tests/SuperClaudeSentinelTests"
        )
    ]
)
