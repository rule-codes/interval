// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "interval",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Interval", targets: ["Interval"]),

        .library(name: "Interval Foundation Integration", targets: ["Interval Foundation Integration"]),
        .library(name: "Interval Test Support", targets: ["Interval Test Support"]),
    ],
    traits: [
        .trait(name: "Finite", description: "Finite integration"),

        .trait(name: "Pair", description: "Pairing interval labels with payloads"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/pair", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/advancement",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/difference",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/subtraction",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Interval",
            dependencies: [
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Index", package: "index"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Pair", package: "pair"),
                .product(name: "Advancement", package: "advancement"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Sources/Interval"
        ),

        .target(
            name: "Interval Foundation Integration",
            dependencies: [
                .target(name: "Interval")
            ],
            path: "Sources/Interval Foundation Integration"
        ),
        .target(
            name: "Interval Test Support",
            dependencies: [
                .target(name: "Interval")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Interval Tests",
            dependencies: [
                .target(name: "Interval"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "Interval Test Support"),
            ],
            path: "Tests/Interval Tests"
        ),
        .testTarget(
            name: "Interval Finite Tests",
            dependencies: [
                .target(name: "Interval"),
                .target(name: "Interval Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Interval Finite Tests"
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
