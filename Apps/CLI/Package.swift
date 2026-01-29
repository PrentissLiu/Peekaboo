// swift-tools-version: 5.8
import Foundation
import PackageDescription

let packageDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let infoPlistPath = ProcessInfo.processInfo.environment["PEEKABOO_CLI_INFO_PLIST_PATH"] ??
    packageDirectory.appendingPathComponent("Sources/Resources/Info.plist").path

#if swift(>=5.9)
let concurrencyBaseSettings: [SwiftSetting] = [
    .enableExperimentalFeature("StrictConcurrency"),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableExperimentalFeature("RetroactiveConformances"),
]

let cliConcurrencySettings = concurrencyBaseSettings + [
    .defaultIsolation(MainActor.self),
]

let swiftTestingSettings = cliConcurrencySettings + [
    .enableExperimentalFeature("SwiftTesting"),
]

let supportsSwiftTesting = true
#else
let concurrencyBaseSettings: [SwiftSetting] = []
let cliConcurrencySettings: [SwiftSetting] = []
let swiftTestingSettings: [SwiftSetting] = []
let supportsSwiftTesting = false
#endif

let includeAutomationTests = ProcessInfo.processInfo.environment["PEEKABOO_INCLUDE_AUTOMATION_TESTS"] == "true"

var targets: [Target] = [
        .target(
            name: "PeekabooCLI",
            dependencies: [
            .product(name: "Commander", package: "Commander"),
            .product(name: "MCP", package: "MCP"),
            .product(name: "Spinner", package: "Spinner"),
            .product(name: "TauTUI", package: "TauTUI"),
            .product(name: "PeekabooCore", package: "PeekabooCore"),
            .product(name: "PeekabooBridge", package: "PeekabooCore"),
            .product(name: "PeekabooVisualizer", package: "PeekabooVisualizer"),
            .product(name: "Tachikoma", package: "Tachikoma"),
            .product(name: "TachikomaMCP", package: "Tachikoma"),
            .product(name: "Swiftdansi", package: "Swiftdansi"),
            ],
            path: "Sources/PeekabooCLI",
        swiftSettings: cliConcurrencySettings),
    .executableTarget(
        name: "peekaboo",
        dependencies: [
            "PeekabooCLI",
        ],
        path: "Sources/PeekabooExec",
        swiftSettings: cliConcurrencySettings,
        linkerSettings: [
            .unsafeFlags([
                "-Xlinker", "-sectcreate",
                "-Xlinker", "__TEXT",
                "-Xlinker", "__info_plist",
                "-Xlinker", infoPlistPath,
                // Ensure LC_UUID is generated for macOS 26 compatibility
                "-Xlinker", "-random_uuid",
            ]),
        ]),
]

if supportsSwiftTesting {
    targets.append(
        .testTarget(
            name: "CoreCLITests",
            dependencies: [
                "PeekabooCLI",
                .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
                .product(name: "PeekabooAutomation", package: "PeekabooCore"),
                .product(name: "PeekabooAgentRuntime", package: "PeekabooCore"),
                .product(name: "PeekabooCore", package: "PeekabooCore"),
            ],
            path: "Tests/CoreCLITests",
            swiftSettings: swiftTestingSettings)
    )
    targets.append(
        .testTarget(
            name: "CLIRuntimeTests",
            dependencies: [
                "PeekabooCLI",
                .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
                .product(name: "Subprocess", package: "swift-subprocess"),
            ],
            path: "Tests/CLIRuntimeTests",
            swiftSettings: swiftTestingSettings)
    )
}

if includeAutomationTests, supportsSwiftTesting {
    targets.append(
        .testTarget(
            name: "CLIAutomationTests",
            dependencies: [
                "PeekabooCLI",
                .product(name: "PeekabooFoundation", package: "PeekabooFoundation"),
                .product(name: "PeekabooCore", package: "PeekabooCore"),
                .product(name: "PeekabooAgentRuntime", package: "PeekabooCore"),
                .product(name: "PeekabooAutomation", package: "PeekabooCore"),
                .product(name: "Subprocess", package: "swift-subprocess"),
            ],
            path: "Tests/CLIAutomationTests",
            resources: [
                .process("__snapshots__"),
            ],
            swiftSettings: swiftTestingSettings)
    )
}



var dependencies: [Package.Dependency] = [
    .package(path: "../../Commander"),
    .package(path: "../../MCP"),
    .package(url: "https://github.com/dominicegginton/Spinner", from: "2.1.0"),
    .package(path: "../../TauTUI"),
    .package(path: "../../Core/PeekabooFoundation"),
    .package(path: "../../Core/PeekabooVisualizer"),
    .package(path: "../../Core/PeekabooCore"),
    .package(path: "../../Tachikoma"),
    .package(path: "../../Swiftdansi"),
]

if supportsSwiftTesting {
    dependencies.append(.package(url: "https://github.com/swiftlang/swift-subprocess.git", from: "0.2.1"))
}

let package = Package(
    name: "peekaboo",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .executable(
            name: "peekaboo",
            targets: ["peekaboo"]),
    ],
    dependencies: dependencies,
    targets: targets
)
