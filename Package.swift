// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "NNLog",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "NNLog",
            targets: ["NNLog"]
        )
    ],
    targets: [
        .target(
            name: "NNLog"
        ),
        .testTarget(
            name: "NNLogTests",
            dependencies: ["NNLog"]
        )
    ]
)
