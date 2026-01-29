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
    name: "PeekabooExternalDependencies",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooExternalDependencies",
            targets: ["PeekabooExternalDependencies"]),
    ],
    dependencies: [
        // External dependencies centralized here
        .package(path: "../../AXorcist"),
        // Use Swift 5.8-compatible releases.
        .package(url: "https://github.com/apple/swift-algorithms", from: "1.0.0"),
        .package(path: "../../Commander"),
        .package(url: "https://github.com/apple/swift-log", from: "1.5.0"),
        .package(url: "https://github.com/apple/swift-system", from: "1.1.1"),
        .package(url: "https://github.com/apple/swift-collections", from: "1.0.4"),
    ],
    targets: [
        .target(
            name: "PeekabooExternalDependencies",
            dependencies: [
                .product(name: "AXorcist", package: "AXorcist"),
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "Commander", package: "Commander"),
                .product(name: "Logging", package: "swift-log"),
                .product(name: "SystemPackage", package: "swift-system"),
                .product(name: "OrderedCollections", package: "swift-collections"),
            ],
            swiftSettings: approachableConcurrencySettings),
    ]
)
