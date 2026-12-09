# VantageAds iOS SDK – Swift Package

VantageAds is an iOS SDK that enables publishers to monetize their apps by running
a header bidding auction through InMobi's Prebid Server and rendering the winning
ad using InMobi's ad SDK.

**Supported ad formats:** Banner, Interstitial, Rewarded

## Requirements

- iOS 13.0+
- Xcode 16+
- Swift 5.0+

## Installation via Swift Package Manager

### Xcode

1. Open your project and choose **File → Add Package Dependencies…**
2. Enter the package URL:

   ```
   https://github.com/InMobi/VantageSDK-Swift-Package
   ```

3. Set the dependency rule to **Up to Next Major Version** starting at `1.0.0`.
4. Add the **VantageAds** library to your app target.

### Package.swift

```swift
dependencies: [
    .package(
        url: "https://github.com/InMobi/VantageSDK-Swift-Package",
        from: "1.0.0"
    )
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "VantageAds", package: "VantageSDK-Swift-Package")
        ]
    )
]
```

Then import the SDK:

```swift
import VantageAds
```

## Dependencies

Adding this package also brings in the following packages automatically:

| Package | Minimum version |
| --- | --- |
| [InMobiSDK](https://github.com/InMobi/InMobiSDK-Swift-Package) | 11.3.0 |
| [Google Mobile Ads SDK](https://github.com/googleads/swift-package-manager-google-mobile-ads) | 13.0.0 |

If your app already uses Google Mobile Ads or InMobiSDK, make sure its version
satisfies the ranges above. Otherwise Swift Package Manager will report a
version conflict.

## Privacy

The SDK ships with a privacy manifest (`PrivacyInfo.xcprivacy`). It declares no
tracking and no collected data types, and one required-reason API
(`UserDefaults`, reason `CA92.1`).

## Documentation

Visit [http://www.inmobi.com/sdk](http://www.inmobi.com/sdk) for full documentation.

## License

See [LICENSE](LICENSE).
