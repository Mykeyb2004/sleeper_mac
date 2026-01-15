// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Sleeper",
    platforms: [
        .macOS(.v14) // macOS Sonoma or later for modern SwiftUI features
    ],
    products: [
        .executable(name: "Sleeper", targets: ["Sleeper"])
    ],
    targets: [
        .executableTarget(
            name: "Sleeper",
            path: "Sources/Sleeper",
            resources: [
                .process("Resources")
            ]
        )
    ]
)
