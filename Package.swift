// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NotchNook",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(
            name: "NotchNook",
            targets: ["NotchNook"])
    ],
    targets: [
        .executableTarget(
            name: "NotchNook",
            path: "Sources")
    ]
)
