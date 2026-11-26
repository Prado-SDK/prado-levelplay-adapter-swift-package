// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PradoIronSourceAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "PradoIronSourceAdapter",
            targets: ["PradoIronSourceAdapterTarget"]
        )
    ],
    dependencies: [
            .package(url: "https://github.com/Prado-SDK/prado-sdk-swift-package.git", from: "11.0.0"),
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
            url: "https://github.com/Prado-SDK/prado-ios-frameworks/raw/refs/heads/main/mediation/ironSource/3.0.0/PradoIronSourceAdapter.zip",
            checksum: "53356ee5fcdadd8becb154fc1df2ffe7bff9d7937ddeb8b6214b40175fa182f2"
        )
    ]
)
