// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillGroMoreAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "GroMoreAdapter", targets: ["GroMoreAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.9.9")
    ],
    targets: [
        .binaryTarget(name: "WindMillGroMoreAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/5cf17b6f5ce79afd7c5cd839c77c6b75ca4b983c652a56582833ab1af68a857e/WindMillGroMoreAdapter.xcframework.zip", checksum: "5cf17b6f5ce79afd7c5cd839c77c6b75ca4b983c652a56582833ab1af68a857e"),
        .target(name: "GroMoreAdapterSupport", dependencies: [
            .target(name: "WindMillGroMoreAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "CSJMediation", package: "ads-cn"),
            .product(name: "BUAdSDK", package: "ads-cn")
        ])
    ]
)
