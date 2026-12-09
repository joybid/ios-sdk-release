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
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidSDK-0.3.0.xcframework.zip",
            checksum: "498722ffec07fdcdc3025bedbca00e233d2b978025873e831d8dd55fc5e507f1"
        ),
        .binaryTarget(
            name: "JoyBidAdMobAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidAdMobAdapter-0.3.0.xcframework.zip",
            checksum: "7733d708371a74e3231e094e6ccc7389a44d73c9bded7805f7ea7168ad3d278c"
        ),
        .binaryTarget(
            name: "JoyBidMaxAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidMaxAdapter-0.3.0.xcframework.zip",
            checksum: "3c1ae6237d0f8664e95666bcee2fe438085ba9ed4ff970597cae9a577323cdd4"
        ),
        .binaryTarget(
            name: "JoyBidTopOnAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidTopOnAdapter-0.3.0.xcframework.zip",
            checksum: "55286e5ef99255682de8c83151eacae2e51352166a20ab30d73990d2f3ed5b21"
        ),
        .binaryTarget(
            name: "JoyBidTradPlusAdapter",
            url: "https://res.wooymoon.com/sdk/release/ios/JoyBidTradPlusAdapter-0.3.0.xcframework.zip",
            checksum: "e8b008a36b0e10655c7c01a159f9d469fc0984bc3376991486cac5fe90170043"
        ),
    ]
)
