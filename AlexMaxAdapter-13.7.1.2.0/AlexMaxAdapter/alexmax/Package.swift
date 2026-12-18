// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "AlexMaxLocalSPM",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "AlexMaxLocalSPM", type: .dynamic, targets: ["AlexMaxSPMTarget"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/applovin/applovin-max-swift-package.git",
            exact: "13.7.1"
        )
    ],
    targets: [
        .target(
            name: "AlexMaxSPMTarget",
            dependencies: [
                .product(name: "AppLovinSDK", package: "applovin-max-swift-package")
            ],
            path: "Sources/AlexMaxSPMTarget"
        )
    ]
)
