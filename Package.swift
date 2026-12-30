// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillGroMoreAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "GroMoreAdapter", targets: ["GroMoreAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.9.9")
    ],
    targets: [
        .binaryTarget(name: "WindMillGroMoreAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/fa5cfdcf50d1193150c443d938d653ce6becc5a97d10d89be1872eaa5164ee16/WindMillGroMoreAdapter.xcframework.zip", checksum: "fa5cfdcf50d1193150c443d938d653ce6becc5a97d10d89be1872eaa5164ee16"),
        .target(name: "GroMoreAdapterSupport", dependencies: [
            .target(name: "WindMillGroMoreAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "CSJMediation", package: "ads-cn"),
            .product(name: "BUAdSDK", package: "ads-cn")
        ])
    ]
)
