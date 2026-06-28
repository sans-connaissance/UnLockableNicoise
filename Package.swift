// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "UnLockableNicoise",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
        .tvOS(.v17),
        .watchOS(.v10)
    ],
    products: [
        .library(
            name: "UnLockableNicoise",
            targets: ["UnLockableNicoise"]
        ),
        .executable(
            name: "UnLockableNicoiseDemo",
            targets: ["UnLockableNicoiseDemo"]
        ),
    ],
    targets: [
        .target(
            name: "UnLockableNicoise"
        ),
        .executableTarget(
            name: "UnLockableNicoiseDemo",
            dependencies: ["UnLockableNicoise"]
        ),
        .testTarget(
            name: "UnLockableNicoiseTests",
            dependencies: ["UnLockableNicoise"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
