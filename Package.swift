// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "swift-draw-probability",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "swift-draw-probability",
            targets: ["swift-draw-probability"]),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "swift-draw-probability"),
        .testTarget(
            name: "swift-draw-probabilityTests",
            dependencies: ["swift-draw-probability"]
        ),
    ]
)
