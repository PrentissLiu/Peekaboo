// swift-tools-version: 5.8

import PackageDescription

#if swift(>=5.9)
let approachableConcurrencySettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
]
#else
let approachableConcurrencySettings: [SwiftSetting] = []
#endif

let foundationTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags(["-parse-as-library"]),
]

let package = Package(
    name: "PeekabooFoundation",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooFoundation",
            targets: ["PeekabooFoundation"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "PeekabooFoundation",
            dependencies: [],
            swiftSettings: foundationTargetSettings),
        .testTarget(
            name: "PeekabooFoundationTests",
            dependencies: ["PeekabooFoundation"],
            swiftSettings: approachableConcurrencySettings),
    ]
)
