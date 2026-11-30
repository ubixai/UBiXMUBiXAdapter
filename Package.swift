// swift-tools-version: 5.9
// Host target Other Linker Flags: $(inherited) -ObjC
import PackageDescription

let package = Package(
    name: "UBiXMUBiXAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "UBiXMUBiXAdapter",
            targets: [
                "UBiXMUBiXAdapterLink",
                "UBiXMUBiXAdapter",
            ]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/ubixai/UBiXAdSDK.git",
            exact: "2.12.2"
        ),
        .package(
            url: "https://github.com/ubixai/UBiXMediationSDK.git",
            exact: "2.13.3"
        ),
    ],
    targets: [
        .target(
            name: "UBiXMUBiXAdapterLink",
            dependencies: [
                .product(name: "UBiXMerakSDK", package: "UBiXAdSDK"),
                .product(
                    name: "UBiXMediationSDK",
                    package: "UBiXMediationSDK"
                ),
                "UBiXMUBiXAdapter",
            ],
            path: "SPM/UBiXMUBiXAdapterLink",
            publicHeadersPath: "include"
        ),
        .binaryTarget(
            name: "UBiXMUBiXAdapter",
            path: "UBiXMUBiXAdapter/UBiXMUBiXAdapter.xcframework"
        ),
    ]
)
