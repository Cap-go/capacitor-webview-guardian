// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorWebviewGuardian",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorWebviewGuardian",
            targets: ["WebviewGuardianPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "WebviewGuardianPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/WebviewGuardianPlugin"),
        .testTarget(
            name: "WebviewGuardianPluginTests",
            dependencies: ["WebviewGuardianPlugin"],
            path: "ios/Tests/WebviewGuardianPluginTests")
    ]
)
