// swift-tools-version:5.9
import PackageDescription

// Rewritten by the release pipeline — keep each on its own line.
let version = "1.2.1"
let checksum = "4b17fc14a23a828001e90879617d42a95b2f95a56df219625ec4e5078b2c5076"

let package = Package(
    name: "AbleIDSDK",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "AbleIDSDK", targets: ["AbleIDSDKWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/regulaforensics/FaceSDK-Swift-Package.git",
                 exact: "8.5.5401"),
        .package(url: "https://github.com/regulaforensics/FaceCoreBasic-Swift-Package.git",
                 exact: "8.5.2926")
    ],
    targets: [
        .binaryTarget(
            name: "AbleIDSDK",
            url: "https://github.com/theabletechnologies/AbleIDSDK/releases/download/\(version)/AbleIDSDK.zip",
            checksum: checksum
        ),
        .target(
            name: "AbleIDSDKWrapper",
            dependencies: [
                .target(name: "AbleIDSDK"),
                .product(name: "FaceSDK", package: "FaceSDK-Swift-Package"),
                .product(name: "FaceCoreBasic", package: "FaceCoreBasic-Swift-Package")
            ]
        )
    ]
)
