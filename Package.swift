// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "SendbirdAuthSDK",
    platforms: [
        .iOS(.v13),
        .macOS(.v11),
    ],
    products: [
        .library(
            name: "SendbirdAuthSDK",
            targets: ["SendbirdAuthSDK"]
        ),
        .library(
            name: "SendbirdAuthSDKStatic",
            targets: ["SendbirdAuthSDKStatic"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "SendbirdAuthSDK",
            url: "https://github.com/sendbird/sendbird-auth-ios/releases/download/1.2.4/SendbirdAuthSDK.xcframework.zip",
            checksum: "f63c98e8aa2c7af699589b71dfb327f356416e50900dda3ec0725b94a8fe595d"
        ),
        .binaryTarget(
            name: "SendbirdAuthSDKStatic",
            url: "https://github.com/sendbird/sendbird-auth-ios/releases/download/1.2.4/SendbirdAuthSDKStatic.xcframework.zip",
            checksum: "1fe786f9c1dce77ea7bfd070b843780c80b93ed926b8e0e735192b0e2da67a5b"
        ),
    ]
)

