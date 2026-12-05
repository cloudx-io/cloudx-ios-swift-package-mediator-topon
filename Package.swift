// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXTopOnMediator",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXTopOnMediator",
            targets: ["CloudXTopOnMediatorPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.14.0"
        ),
        .package(
            url: "https://github.com/topon-packages/TPNiOS_SPM.git",
            exact: "6.5.94"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXTopOnMediator",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-topon/releases/download/binary/6059400.0.0/CloudXTopOnMediator.xcframework.zip",
            checksum: "21802cb5ebe7d7c2f094ae5b170b1971af4c3c8fbb146bb1b629d20aa33a21a8"
        ),
        .target(
            name: "CloudXTopOnMediatorPackage",
            dependencies: [
                "CloudXTopOnMediator",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "TPNiOS", package: "tpnios_spm"),
            ],
            linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3"), .linkedLibrary("xml2"), .linkedLibrary("resolv")]
        ),
        .testTarget(
            name: "CloudXTopOnMediatorSwiftTests",
            dependencies: ["CloudXTopOnMediatorPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXTopOnMediatorObjCTests",
            dependencies: ["CloudXTopOnMediatorPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
