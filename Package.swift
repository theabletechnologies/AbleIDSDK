// swift-tools-version:5.9
import PackageDescription

// Rewritten by the release pipeline — keep each on its own line.
let version = "1.3.2"
let checksum = "b0ca7eacbbe6d48935efc591b64106ebda7b12b1fc5aa802cf2dd1a82a13272e"

let package = Package(
    name: "AbleIDSDK",
    platforms: [.iOS("15.6")],
    products: [
        .library(name: "AbleIDSDK", targets: ["AbleIDSDKWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/regulaforensics/FaceSDK-Swift-Package.git",
                 exact: "8.5.5434"),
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
