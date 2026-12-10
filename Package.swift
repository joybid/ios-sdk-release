// swift-tools-version:5.7
import PackageDescription

// CDN: https://res.wooymoon.com/sdk/release/ios/
// 只勾选一个 Adapter Product（已含 Core）；勿再勾 JoyBidSDK。
let package = Package(
    name: "JoyBidSDK",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(name: "JoyBidSDK", targets: ["JoyBidSDK"]),
        .library(name: "JoyBidAdMobAdapter", targets: ["JoyBidAdMobAdapter", "JoyBidSDK"]),
        .library(name: "JoyBidMaxAdapter", targets: ["JoyBidMaxAdapter", "JoyBidSDK"]),
        .library(name: "JoyBidTopOnAdapter", targets: ["JoyBidTopOnAdapter", "JoyBidSDK"]),
        .library(name: "JoyBidTradPlusAdapter", targets: ["JoyBidTradPlusAdapter", "JoyBidSDK"]),
    ],
    targets: [
        .binaryTarget(
            name: "JoyBidSDK",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidSDK-0.3.2.xcframework.zip",
            checksum: "65327fe399909256bfe5e5977e8dce249f3739dc4bbdda5a92e0e0f1741f2627"
        ),
        .binaryTarget(
            name: "JoyBidAdMobAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidAdMobAdapter-0.3.2.xcframework.zip",
            checksum: "7daded39c78ee11909819d388612e18816c1c1149854a9596141265f14373036"
        ),
        .binaryTarget(
            name: "JoyBidMaxAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidMaxAdapter-0.3.2.xcframework.zip",
            checksum: "e736401bc69ad8f06ea83b4853efaa2c7fa93859115fca3802c8c950bc1854be"
        ),
        .binaryTarget(
            name: "JoyBidTopOnAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidTopOnAdapter-0.3.2.xcframework.zip",
            checksum: "bbf615c11da6b47aa900e76020929ef803a614cc27eb3072ccedbb01c4c77d43"
        ),
        .binaryTarget(
            name: "JoyBidTradPlusAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidTradPlusAdapter-0.3.2.xcframework.zip",
            checksum: "e957ee2d8c70823cec4310ce93495c4f70d9157b3c74ae22a257cff5e615c46b"
        ),
    ]
)
