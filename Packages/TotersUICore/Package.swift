// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TotersUICore",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "TotersUICore",
            targets: ["TotersUICore"]),
    ],
    dependencies: [
        .package(url: "https://github.com/hmlongco/Factory", from: "2.4.3"),
    ],
    targets: [
        .target(
            name: "TotersUICore",
            dependencies: ["Factory"],
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "TotersUICoreTests",
            dependencies: ["TotersUICore"]
        ),
    ]
)
