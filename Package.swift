// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "axis",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Axis", targets: ["Axis"]),
        .library(name: "Axis Foundation Integration", targets: ["Axis Foundation Integration"]),
        .library(name: "Axis Test Support", targets: ["Axis Test Support"]),
        .library(name: "Axis Direction", targets: ["Axis Direction"]),
    ],
    traits: [
        .trait(name: "Direction", description: "Direction integration"),
    ],
    dependencies: [

        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/finite",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/direction", branch: "main"),
    ],
    targets: [
        .target(
            name: "Axis",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Axis"
        ),

        .target(
            name: "Axis Foundation Integration",
            dependencies: [
                .target(name: "Axis")
            ],
            path: "Sources/Axis Foundation Integration"
        ),
        .target(
            name: "Axis Test Support",
            dependencies: [
                .target(name: "Axis"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Axis Tests",
            dependencies: [
                .target(name: "Axis"),
                .target(name: "Axis Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Axis Tests"
        ),
        .target(
            name: "Axis Direction",
            dependencies: [
                .target(name: "Axis"),
                .product(name: "Direction", package: "direction"),
            ]
        ),
        .testTarget(
            name: "Axis Direction Tests",
            dependencies: [
                .target(name: "Axis Direction"),
                .target(name: "Axis"),
                .product(name: "Direction", package: "direction"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
