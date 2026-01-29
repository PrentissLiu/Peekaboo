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

let protocolTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags([
        "-Xfrontend", "-warn-long-function-bodies=50",
        "-Xfrontend", "-warn-long-expression-type-checking=50",
    ], .when(configuration: .debug)),
]

let kitTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags(["-parse-as-library"]),
]

let coreTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags(["-parse-as-library"]),
]

let package = Package(
    name: "Peekaboo",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooFoundation",
            targets: ["PeekabooFoundation"]),
        .library(
            name: "PeekabooProtocols",
            targets: ["PeekabooProtocols"]),
        .library(
            name: "PeekabooAutomationKit",
            targets: ["PeekabooAutomationKit"]),
        .library(
            name: "PeekabooBridge",
            targets: ["PeekabooBridge"]),
    ],
    dependencies: [
        .package(path: "AXorcist"),
        .package(url: "https://github.com/apple/swift-algorithms", from: "1.0.0"),
    ],
    targets: [
        .target(
            name: "PeekabooFoundation",
            dependencies: [],
            path: "Core/PeekabooFoundation/Sources/PeekabooFoundation",
            swiftSettings: foundationTargetSettings),
        .target(
            name: "PeekabooProtocols",
            dependencies: [
                "PeekabooFoundation",
            ],
            path: "Core/PeekabooProtocols/Sources/PeekabooProtocols",
            swiftSettings: protocolTargetSettings),
        .target(
            name: "PeekabooAutomationKit",
            dependencies: [
                "PeekabooFoundation",
                "PeekabooProtocols",
                .product(name: "AXorcist", package: "AXorcist"),
                .product(name: "Algorithms", package: "swift-algorithms"),
            ],
            path: "Core/PeekabooAutomationKit/Sources/PeekabooAutomationKit",
            exclude: ["Core/README.md"],
            swiftSettings: kitTargetSettings),
        .target(
            name: "PeekabooBridge",
            dependencies: [
                "PeekabooAutomationKit",
                "PeekabooFoundation",
            ],
            path: "Core/PeekabooCore/Sources/PeekabooBridge",
            swiftSettings: coreTargetSettings)
    ]
)
