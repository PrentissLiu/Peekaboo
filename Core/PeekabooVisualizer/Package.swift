// swift-tools-version: 5.8

import PackageDescription

#if swift(>=5.9)
let approachableConcurrencySettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
]
let supportsSwiftTesting = true
#else
let approachableConcurrencySettings: [SwiftSetting] = []
let supportsSwiftTesting = false
#endif

let visualizerTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags(["-parse-as-library"]),
]

let testTargetSettings: [SwiftSetting] = {
    var base = approachableConcurrencySettings
    #if swift(>=5.9)
    base.append(.enableExperimentalFeature("SwiftTesting"))
    #endif
    return base
}()

var targets: [Target] = [
    .target(
        name: "PeekabooVisualizer",
        dependencies: [
            .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            .product(name: "PeekabooProtocols", package: "PeekabooProtocols"),
            .product(name: "Algorithms", package: "swift-algorithms"),
        ],
        swiftSettings: visualizerTargetSettings),
]

if supportsSwiftTesting {
    targets.append(
        .testTarget(
            name: "PeekabooVisualizerTests",
            dependencies: [
                "PeekabooVisualizer",
                .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
                .product(name: "PeekabooProtocols", package: "PeekabooProtocols"),
            ],
            swiftSettings: testTargetSettings)
    )
}

let package = Package(
    name: "PeekabooVisualizer",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooVisualizer",
            targets: ["PeekabooVisualizer"]),
    ],
    dependencies: [
        .package(path: "../PeekabooFoundation"),
        .package(path: "../PeekabooProtocols"),
        .package(url: "https://github.com/apple/swift-algorithms", from: "1.0.0"),
    ],
    targets: targets
)
