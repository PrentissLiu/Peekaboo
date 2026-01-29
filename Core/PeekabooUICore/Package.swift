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
    name: "PeekabooUICore",
    platforms: [.macOS(.v13)],
    products: [
        .library(
            name: "PeekabooUICore",
            targets: ["PeekabooUICore"]),
    ],
    dependencies: [
        .package(path: "../PeekabooCore"),
        .package(path: "../../AXorcist"),
    ],
    targets: [
        .target(
            name: "PeekabooUICore",
            dependencies: [
                .product(name: "PeekabooCore", package: "PeekabooCore"),
                .product(name: "AXorcist", package: "AXorcist"),
            ],
            swiftSettings: approachableConcurrencySettings),
        .testTarget(
            name: "PeekabooUITests",
            dependencies: ["PeekabooUICore"],
            swiftSettings: approachableConcurrencySettings),
    ])
