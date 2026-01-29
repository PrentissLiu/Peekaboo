// swift-tools-version: 5.8
import PackageDescription

let package = Package(
    name: "DisplayWidth",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(name: "DisplayWidth", targets: ["DisplayWidth"]),
    ],
    targets: [
        .target(
            name: "DisplayWidth",
            path: "Sources/DisplayWidth")
    ]
)
