// swift-tools-version: 5.9
// Package.swift - Swift Package Manager configuration
// Note: For a full Xcode project, use .xcodeproj instead.
// This file is for reference / Swift Package Manager compatibility.

import PackageDescription

let package = Package(
    name: "FileRecoveryApp",
    platforms: [
        .iOS(.v16),
        .macCatalyst(.v16)
    ],
    products: [
        .library(
            name: "FileRecoveryApp",
            targets: ["FileRecoveryApp"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "FileRecoveryApp",
            dependencies: [],
            path: ".",
            sources: [
                "Sources",
                "Models",
                "Views",
                "ViewModels",
                "Services",
                "Utils"
            ],
            resources: [
                .process("Resources")
            ],
            swiftSettings: [
                .define("DEBUG", .when(configuration: .debug)),
                .unsafeFlags(["-Xfrontend", "-enable-experimental-concurrency"])
            ]
        ),
        .testTarget(
            name: "FileRecoveryAppTests",
            dependencies: ["FileRecoveryApp"],
            path: "Tests"
        )
    ]
)
