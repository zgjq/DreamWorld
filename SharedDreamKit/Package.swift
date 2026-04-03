// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "SharedDreamKit",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "SharedDreamKit", targets: ["SharedDreamKit"])
    ],
    targets: [
        .target(name: "SharedDreamKit", path: "Sources/SharedDreamKit")
    ]
)
