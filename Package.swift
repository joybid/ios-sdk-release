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
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidSDK-0.3.1.xcframework.zip",
            checksum: "2ab205a075a17c5ae46deed6269a7a0f015d861221e2254458ff33526c91bb5a"
        ),
        .binaryTarget(
            name: "JoyBidAdMobAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidAdMobAdapter-0.3.1.xcframework.zip",
            checksum: "1d3ce8575ef55dea24a3c56680e5e6440a175394433479f40adeef69e73c9c4c"
        ),
        .binaryTarget(
            name: "JoyBidMaxAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidMaxAdapter-0.3.1.xcframework.zip",
            checksum: "159e559302c8bda2723d6128800628f96dd9b8c4e0adca93b48fb0c8498e1777"
        ),
        .binaryTarget(
            name: "JoyBidTopOnAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidTopOnAdapter-0.3.1.xcframework.zip",
            checksum: "717f7b50e4c2d96d8a5e4f876cb02b375ff4e4c46eb1bb91e409751567eb4e14"
        ),
        .binaryTarget(
            name: "JoyBidTradPlusAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidTradPlusAdapter-0.3.1.xcframework.zip",
            checksum: "a010bc14475dc5a7ba30983ec4f0c970a26aed4dafc8138da683a35752c16f28"
        ),
    ]
)
