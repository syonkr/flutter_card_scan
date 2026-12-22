// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "flutter_card_scan",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "flutter-card-scan", targets: ["flutter_card_scan"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "flutter_card_scan",
            dependencies: [
                "CardScan",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        ),
        // CardScan's own Package.swift points at downloads.getbouncer.com, which is offline.
        // The tagged source archive on GitHub contains the same CardScan.xcframework.
        .binaryTarget(
            name: "CardScan",
            url: "https://github.com/getbouncer/cardscan-ios/archive/refs/tags/2.0.9.zip",
            checksum: "e336c47cc310b95214fe0c22193c86b730687cefce3ccbc08cf867dd92a13067"
        )
    ]
)
