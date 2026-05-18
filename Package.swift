// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "ESPProvisionWrapper",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "ESPProvisionWrapper",
            targets: ["ESPProvisionWrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/espressif/esp-idf-provisioning-ios.git", from: "2.0.0")
    ],
    targets: [
        .target(
            name: "ESPProvisionWrapper",
            dependencies: [
                .product(name: "ESPProvision", package: "esp-idf-provisioning-ios")
            ],
            path: "Source"
        )
    ]
)
