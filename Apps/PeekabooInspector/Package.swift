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
    name: "PeekabooInspector",
    platforms: [.macOS(.v13)],
    products: [
        .executable(
            name: "PeekabooInspector",
            targets: ["PeekabooInspector"]),
    ],
    dependencies: [
        .package(path: "../../AXorcist"),
        .package(path: "../../Core/PeekabooCore"),
        .package(path: "../../Core/PeekabooUICore"),
    ],
    targets: [
        .executableTarget(
            name: "PeekabooInspector",
            dependencies: [
                .product(name: "AXorcist", package: "AXorcist"),
                .product(name: "PeekabooCore", package: "PeekabooCore"),
                .product(name: "PeekabooUICore", package: "PeekabooUICore"),
            ],
            path: "Inspector",
            exclude: ["Info.plist", "PeekabooInspector.entitlements", "AppIcon.icon-source"],
            resources: [
                .process("Assets.xcassets"),
            ],
            swiftSettings: approachableConcurrencySettings),
        .testTarget(
            name: "PeekabooInspectorTests",
            dependencies: ["PeekabooInspector"],
            path: "Tests/PeekabooInspectorTests",
            swiftSettings: approachableConcurrencySettings),
    ])
