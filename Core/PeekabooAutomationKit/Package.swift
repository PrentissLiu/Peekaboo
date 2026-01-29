// swift-tools-version: 5.8

import PackageDescription

#if swift(>=5.9)
let approachableConcurrencySettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableExperimentalFeature("SwiftTesting"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
]
let supportsSwiftTesting = true
#else
let approachableConcurrencySettings: [SwiftSetting] = []
let supportsSwiftTesting = false
#endif

let swiftTestingExcludes: [String] = supportsSwiftTesting ? [] : [
    "ClickServiceTargetResolutionTests.swift",
    "PermissionsServiceAppleEventTests.swift",
    "PlaceholderTests.swift",
    "TypeServiceTargetResolutionTests.swift",
    "WindowListIndexNormalizationTests.swift",
]

let kitTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags(["-parse-as-library"]),
]

var targets: [Target] = [
    .target(
        name: "PeekabooAutomationKit",
        dependencies: [
            .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            .product(name: "PeekabooProtocols", package: "PeekabooProtocols"),
            .product(name: "AXorcist", package: "AXorcist"),
            .product(name: "Algorithms", package: "swift-algorithms"),
        ],
        exclude: ["Core/README.md"],
        swiftSettings: kitTargetSettings),
]

targets.append(
    .testTarget(
        name: "PeekabooAutomationKitTests",
        dependencies: ["PeekabooAutomationKit"],
        path: "Tests/PeekabooAutomationKitTests",
        exclude: swiftTestingExcludes,
        swiftSettings: approachableConcurrencySettings)
)

let package = Package(
    name: "PeekabooAutomationKit",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooAutomationKit",
            targets: ["PeekabooAutomationKit"]),
    ],
    dependencies: [
        .package(path: "../PeekabooFoundation"),
        .package(path: "../PeekabooProtocols"),
        .package(path: "../../AXorcist"),
        .package(url: "https://github.com/apple/swift-algorithms", from: "1.0.0"),
    ],
    targets: targets
)
