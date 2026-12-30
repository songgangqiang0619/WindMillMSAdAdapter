// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMSAdAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MSAdAdapter", targets: ["MSAdAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://git.adxdata.com/meishu/MSMobAdSDK-SPM.git", exact: "2.7.29-release.0")
    ],
    targets: [
        .binaryTarget(name: "WindMillMSAdAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/ba7232703f5b8cc12d432678bb9aea23ac63d1aaef5fb678146ff03b31abe93f/WindMillMSAdAdapter.xcframework.zip", checksum: "ba7232703f5b8cc12d432678bb9aea23ac63d1aaef5fb678146ff03b31abe93f"),
        .target(name: "MSAdAdapterSupport", dependencies: [
            .target(name: "WindMillMSAdAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "MSMobAdSDK", package: "msmobadsdk-spm")
        ])
    ]
)
