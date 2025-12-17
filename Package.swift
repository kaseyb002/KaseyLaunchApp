// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "KaseyLaunchApp",
    platforms: [
        .iOS(.v17),
        .macOS(.v10_15),
        .tvOS(.v13),
        .watchOS(.v6),
    ],
    products: [
        .library(
            name: "KaseyLaunchApp",
            targets: ["KaseyLaunchApp"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/kaseyb002/KaseyExtensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "KaseyLaunchApp",
            dependencies: [
                .product(name: "KaseyExtensions", package: "KaseyExtensions"),
            ],
        ),
        .testTarget(
            name: "KaseyLaunchAppTests",
            dependencies: ["KaseyLaunchApp"]
        ),
    ]
)
