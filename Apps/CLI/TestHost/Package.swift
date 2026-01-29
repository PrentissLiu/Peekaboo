// swift-tools-version: 5.8
import PackageDescription

#if swift(>=5.9)
let approachableConcurrencySettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .defaultIsolation(MainActor.self),
]
#else
let approachableConcurrencySettings: [SwiftSetting] = []
#endif

let package = Package(
    name: "PeekabooTestHost",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .executable(
            name: "PeekabooTestHost",
            targets: ["PeekabooTestHost"]
        ),
    ],
    targets: [
        .executableTarget(
            name: "PeekabooTestHost",
            path: ".",
            sources: ["TestHostApp.swift", "ContentView.swift"],
            swiftSettings: approachableConcurrencySettings
        ),
    ]
)
