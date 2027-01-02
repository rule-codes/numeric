// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "numeric",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Numeric", targets: ["Numeric"]),
        .library(name: "Numeric Symmetry", targets: ["Numeric Symmetry"]),
        .library(name: "Numeric Test Support", targets: ["Numeric Test Support"]),
    ],
    traits: [
        .trait(name: "Finite", description: "Numeric Finite integration"),
        .trait(name: "Complex", description: "Complex Numeric Relaxed integration"),
        .trait(name: "Symmetry", description: "Numeric Symmetry: two-dimensional rotations by angle"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/symmetry", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/algebra",
            branch: "main",
            traits: [.trait(name: "Symmetry", condition: .when(traits: ["Symmetry"]))]
        ),
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/complex", branch: "main"),
        .package(url: "https://github.com/rule-codes/exponential", branch: "main"),
        .package(url: "https://github.com/rule-codes/trigonometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/quantizer", branch: "main"),
        .package(url: "https://github.com/rule-codes/rounding", branch: "main"),
        .package(url: "https://github.com/rule-codes/addition", branch: "main"),
        .package(url: "https://github.com/rule-codes/subtraction", branch: "main"),
        .package(url: "https://github.com/rule-codes/multiplication", branch: "main"),
        .package(url: "https://github.com/rule-codes/tolerance", branch: "main"),

        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/pair",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/random", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Numeric",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Index", package: "index", condition: .when(traits: ["Finite"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Finite"])),
                .product(name: "Complex", package: "complex", condition: .when(traits: ["Complex"])),
                .product(name: "Exponential", package: "exponential"),
                .product(name: "Trigonometry", package: "trigonometry"),
                .product(name: "Quantizer", package: "quantizer"),
                .product(name: "Rounding", package: "rounding"),
                .product(name: "Addition", package: "addition"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Multiplication", package: "multiplication"),

                .product(name: "Tagged", package: "tagged"),
                .product(name: "Pair", package: "pair"),
                .target(name: "Numeric Shims"),
            ],
            path: "Sources/Numeric",
            swiftSettings: [.enableExperimentalFeature("Extern")]
        ),
        .target(
            name: "Numeric Shims",
            path: "Sources/Numeric Shims",
            publicHeadersPath: "include"
        ),
        .target(
            name: "Numeric Test Support",
            dependencies: [
                .target(name: "Numeric")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Numeric Tests",
            dependencies: [
                .target(name: "Numeric Test Support"),
                .target(name: "Numeric"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Complex", package: "complex", condition: .when(traits: ["Complex"])),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Index", package: "index", condition: .when(traits: ["Finite"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Finite"])),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Tolerance", package: "tolerance"),
                .product(name: "Random", package: "random"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/Numeric Tests"
        ),
        .target(
            name: "Numeric Symmetry",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Symmetry", package: "symmetry", condition: .when(traits: ["Symmetry"])),
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Symmetry"])),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Symmetry"])),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Symmetry"])),
            ]
        ),
        .testTarget(
            name: "Numeric Symmetry Tests",
            dependencies: [
                .target(name: "Numeric Symmetry"),
                .target(name: "Numeric"),
                .product(name: "Symmetry", package: "symmetry", condition: .when(traits: ["Symmetry"])),
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Symmetry"])),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Symmetry"])),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Symmetry"])),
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
