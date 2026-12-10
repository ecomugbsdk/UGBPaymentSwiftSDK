// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "UGBPaymentSwiftSDK",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "UGBPaymentSwiftSDK",
            targets: ["UGBPaymentSwiftSDK", "UGBPaymentSwiftSDKTelemetry"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "UGBPaymentSwiftSDK",
            path: "./Sources/UGBPaymentSwiftSDK.xcframework"
        ),
        .target(
            name: "UGBPaymentSwiftSDKTelemetry",
            path: "Sources/Telemetry",
            publicHeadersPath: "include",
            linkerSettings: [.linkedFramework("Foundation")]
        )
    ],
    swiftLanguageVersions: [.v5]
)
