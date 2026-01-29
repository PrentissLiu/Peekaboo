// swift-tools-version: 5.8

import Foundation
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

let coreTargetSettings = approachableConcurrencySettings + [
    .unsafeFlags(["-parse-as-library"]),
]

let includeAutomationTests = ProcessInfo.processInfo.environment["PEEKABOO_INCLUDE_AUTOMATION_TESTS"] == "true"
let testTargetSettings: [SwiftSetting] = {
    var base = approachableConcurrencySettings
    #if swift(>=5.9)
    base.append(.enableExperimentalFeature("SwiftTesting"))
    #endif
    if includeAutomationTests {
        base.append(.define("PEEKABOO_INCLUDE_AUTOMATION_TESTS"))
    }
    return base
}()

var targets: [Target] = [
    .target(
        name: "PeekabooAutomation",
        dependencies: [
            .product(name: "PeekabooVisualizer", package: "PeekabooVisualizer"),
            .product(name: "PeekabooAutomationKit", package: "PeekabooAutomationKit"),
            .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            .product(name: "PeekabooProtocols", package: "PeekabooProtocols"),
            .product(name: "PeekabooExternalDependencies", package: "PeekabooExternalDependencies"),
            .product(name: "Tachikoma", package: "Tachikoma"),
            .product(name: "TachikomaAudio", package: "Tachikoma"),
            .product(name: "TachikomaMCP", package: "Tachikoma"),
        ],
        path: "Sources/PeekabooAutomation",
        exclude: [
            "Services/README.md",
        ],
        swiftSettings: coreTargetSettings),
    .target(
        name: "PeekabooBridge",
        dependencies: [
            .product(name: "PeekabooAutomationKit", package: "PeekabooAutomationKit"),
            .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
        ],
        path: "Sources/PeekabooBridge",
        swiftSettings: coreTargetSettings),
    .target(
        name: "PeekabooAgentRuntime",
        dependencies: [
            .target(name: "PeekabooAutomation"),
            .product(name: "PeekabooVisualizer", package: "PeekabooVisualizer"),
            .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            .product(name: "PeekabooProtocols", package: "PeekabooProtocols"),
            .product(name: "PeekabooExternalDependencies", package: "PeekabooExternalDependencies"),
            .product(name: "Tachikoma", package: "Tachikoma"),
            .product(name: "TachikomaMCP", package: "Tachikoma"),
        ],
        path: "Sources/PeekabooAgentRuntime",
        exclude: [
            "Agent/Tools/README.md",
        ],
        swiftSettings: coreTargetSettings),
    .target(
        name: "PeekabooCore",
        dependencies: [
            .target(name: "PeekabooAutomation"),
            .target(name: "PeekabooAgentRuntime"),
            .target(name: "PeekabooBridge"),
            .product(name: "PeekabooVisualizer", package: "PeekabooVisualizer"),
            .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            .product(name: "PeekabooProtocols", package: "PeekabooProtocols"),
            .product(name: "PeekabooExternalDependencies", package: "PeekabooExternalDependencies"),
            .product(name: "Tachikoma", package: "Tachikoma"),
            .product(name: "TachikomaMCP", package: "Tachikoma"),
            .product(name: "TachikomaAudio", package: "Tachikoma"),
        ],
        exclude: [
            "README.md",
        ],
        swiftSettings: coreTargetSettings),
]

if supportsSwiftTesting {
    targets.append(
        .testTarget(
            name: "PeekabooAutomationTests",
            dependencies: [
                "PeekabooAutomation",
                "PeekabooCore",
                .product(name: "PeekabooAutomationKit", package: "PeekabooAutomationKit"),
                .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            ],
            path: "Tests/PeekabooAutomationTests",
            swiftSettings: testTargetSettings)
    )
    targets.append(
        .testTarget(
            name: "PeekabooAgentRuntimeTests",
            dependencies: [
                "PeekabooAgentRuntime",
                "PeekabooCore",
                .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
            ],
            path: "Tests/PeekabooAgentRuntimeTests",
            swiftSettings: testTargetSettings)
    )
    targets.append(
        .testTarget(
            name: "PeekabooTests",
            dependencies: [
                "PeekabooCore",
                "PeekabooAutomation",
                "PeekabooAgentRuntime",
                .product(name: "PeekabooAutomationKit", package: "PeekabooAutomationKit"),
                .product(name: "PeekabooVisualizer", package: "PeekabooVisualizer"),
                "PeekabooFoundation",
                "PeekabooProtocols",
            ],
            resources: [
                .process("Resources"),
            ],
            swiftSettings: testTargetSettings)
    )
}

let package = Package(
    name: "PeekabooCore",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "PeekabooAutomation",
            targets: ["PeekabooAutomation"]),
        .library(
            name: "PeekabooAgentRuntime",
            targets: ["PeekabooAgentRuntime"]),
        .library(
            name: "PeekabooBridge",
            targets: ["PeekabooBridge"]),
        .library(
            name: "PeekabooCore",
            targets: ["PeekabooCore"]),
    ],
    dependencies: [
        .package(path: "../PeekabooAutomationKit"),
        .package(path: "../PeekabooFoundation"),
        .package(path: "../PeekabooProtocols"),
        .package(path: "../PeekabooExternalDependencies"),
        .package(path: "../PeekabooVisualizer"),
        .package(path: "../../Tachikoma"),
    ],
    targets: targets
)
