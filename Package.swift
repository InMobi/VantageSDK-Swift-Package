// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "VantageAds",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "VantageAds",
            targets: ["VantageAdsTarget"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/InMobi/InMobiSDK-Swift-Package",
            from: "11.3.0"
        ),
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
            from: "13.0.0"
        )
    ],
    targets: [
        // Prebuilt VantageAds XCFramework.
        // The ZIP must contain VantageAds.xcframework at its root.
        .binaryTarget(
            name: "VantageAds",
            url: "https://supply.inmobicdn.net/sdk/iOS/Vantage/VantageAds-iOS-SDK-1.0.0.zip",
            checksum: "60ccedb7362c6243c20f137b8f0840e320247000284db095a031da0040df10bd"
        ),

        // Wrapper target for transitive dependencies.
        .target(
            name: "VantageAdsTarget",
            dependencies: [
                "VantageAds",
                .product(
                    name: "InMobiSDK",
                    package: "InMobiSDK-Swift-Package"
                ),
                .product(
                    name: "GoogleMobileAds",
                    package: "swift-package-manager-google-mobile-ads"
                )
            ],
            path: "Sources/VantageAdsDependencies",
            resources: [
                .copy("PrivacyInfo.xcprivacy")
            ],
            linkerSettings: [
                .linkedFramework("WebKit")
            ]
        )
    ]
)

