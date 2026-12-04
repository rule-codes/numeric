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
    ],
    traits: [
        .trait(name: "Finite", description: "Numeric Finite integration"),
        .trait(name: "Complex", description: "Complex Numeric Relaxed integration"),
        .trait(name: "Symmetry", description: "Numeric Symmetry: two-dimensional rotations by angle and shears by scale"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/symmetry", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/algebra",
            branch: "main",
            traits: [.trait(name: "Symmetry", condition: .when(traits: ["Symmetry"]))]
        ),
        .package(url: "https://github.com/rule-codes/angle", branch: "main"),
        .package(url: "https://github.com/rule-codes/scale", branch: "main"),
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
    ],
    targets: [
        .testTarget(
            name: "Numeric Finite Integration Tests",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Numeric Finite Integration Tests"
        ),
        .testTarget(
            name: "Numeric Complex Integration Tests",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Complex", package: "complex"),
            ],
            path: "Tests/Numeric Complex Integration Tests"
        ),
        .target(
            name: "Numeric",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Complex", package: "complex"),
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
            path: "Sources/Numeric"
        ),
        .target(
            name: "Numeric Shims",
            path: "Sources/Numeric Shims",
            publicHeadersPath: "include"
        ),
        .testTarget(
            name: "Numeric Tests",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Tolerance", package: "tolerance"),
            ],
            path: "Tests/Numeric Tests"
        ),
        .target(
            name: "Numeric Symmetry",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Symmetry", package: "symmetry"),
                .product(name: "Algebra", package: "algebra"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Scale", package: "scale"),
                .product(name: "Tagged", package: "tagged"),
            ]
        ),
        .testTarget(
            name: "Numeric Symmetry Tests",
            dependencies: [
                .target(name: "Numeric Symmetry"),
                .target(name: "Numeric"),
                .product(name: "Symmetry", package: "symmetry"),
                .product(name: "Algebra", package: "algebra"),
                .product(name: "Angle", package: "angle"),
                .product(name: "Scale", package: "scale"),
                .product(name: "Tagged", package: "tagged"),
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
            .enableExperimentalFeature("Extern"),
            .treatAllWarnings(as: .error),
        ]
}
