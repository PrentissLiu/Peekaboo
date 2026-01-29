// swift-tools-version: 5.8
// The swift-tools-version declares the minimum version of Swift required to build this package.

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
    name: "Playground",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "Playground",
            targets: ["Playground"]),
    ],
    dependencies: [
        .package(path: "../../Core/PeekabooCore"),
    ],
    targets: [
        .target(
            name: "Playground",
            dependencies: [
                .product(name: "PeekabooCore", package: "PeekabooCore"),
            ],
            path: "Playground",
            exclude: ["PlaygroundApp.swift", "Info.plist", "AppIcon.icon-source"],
            resources: [
                .process("Assets.xcassets"),
            ],
            swiftSettings: approachableConcurrencySettings),
        .testTarget(
            name: "PlaygroundTests",
            dependencies: ["Playground"],
            path: "Tests/PlaygroundTests",
            swiftSettings: approachableConcurrencySettings),
    ],
)
