// swift-tools-version:5.9
import PackageDescription

// Rewritten by the release pipeline — keep each on its own line.
let version = "1.3.1"
let checksum = "069355b2732c928432f854f620d12d7db1c070b5b6aeee8d76de2b7a43b4f4da"

let package = Package(
    name: "AbleIDSDK",
    platforms: [.iOS(.v17)],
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
