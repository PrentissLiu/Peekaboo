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

let protocolTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags([
        "-Xfrontend", "-warn-long-function-bodies=50",
        "-Xfrontend", "-warn-long-expression-type-checking=50",
    ], .when(configuration: .debug)),
]

let package = Package(
    name: "PeekabooProtocols",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooProtocols",
            targets: ["PeekabooProtocols"]),
    ],
    dependencies: [
        .package(path: "../PeekabooFoundation"),
    ],
    targets: [
        .target(
            name: "PeekabooProtocols",
            dependencies: [
                "PeekabooFoundation",
            ],
            swiftSettings: protocolTargetSettings),
        .testTarget(
            name: "PeekabooProtocolsTests",
            dependencies: ["PeekabooProtocols"],
            swiftSettings: approachableConcurrencySettings),
    ]
)
