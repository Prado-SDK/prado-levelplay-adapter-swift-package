// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PradoIronSourceAdapter",
    platforms: [
        .iOS(.v12) // or your minimum supported version
    ],
    products: [
        .library(
            name: "PradoIronSourceAdapter",
            targets: ["PradoIronSourceAdapterTarget"]
        )
    ],
    dependencies: [
        // Dependency on core SDK
        .package(url: "https://github.com/Prado-SDK/prado-sdk-swift-package.git", from: "10.1.3"),
        // Dependency on mediation network SDK
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "PradoIronSourceAdapterTarget",
            dependencies: [
                .product(name: "PradoSDK", package: "prado-sdk-swift-package"),
                .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
                "PradoIronSourceAdapter"
            ]
        ),
        .binaryTarget(
            name: "PradoIronSourceAdapter",
            path: "XCFramework/PradoIronSourceAdapter.xcframework"
        )
    ]
)

