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
        .library(name: "Symmetry Dimension", targets: ["Symmetry Dimension"]),
        .library(name: "Numeric", targets: ["Numeric"]),
        .library(name: "Numeric Foundation Integration", targets: ["Numeric Foundation Integration"]),
        .library(name: "Numeric Test Support", targets: ["Numeric Test Support"]),
    ],
    traits: [
        .trait(name: "Finite", description: "Numeric Finite integration"),
        .trait(name: "Complex", description: "Complex Numeric Relaxed integration"),
        .trait(name: "Symmetry", description: "Symmetry Dimension: two-dimensional rotations by angle and shears by scale"),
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
                .target(name: "Numeric Test Support"),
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
                .target(name: "Numeric Test Support"),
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

        .target(
            name: "Numeric Foundation Integration",
            dependencies: [
                .target(name: "Numeric")
            ],
            path: "Sources/Numeric Foundation Integration"
        ),
        .target(
            name: "Numeric Test Support",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Tagged Test Support", package: "tagged"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Numeric Tests",
            dependencies: [
                .target(name: "Numeric"),
                .target(name: "Numeric Test Support"),
                .product(name: "Tolerance", package: "tolerance"),
            ],
            path: "Tests/Numeric Tests"
        ),
        .target(
            name: "Symmetry Dimension",
            dependencies: [
                .target(name: "Numeric"),
                .product(name: "Symmetry", package: "symmetry", condition: .when(traits: ["Symmetry"])),
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Symmetry"])),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Symmetry"])),
                .product(name: "Scale", package: "scale", condition: .when(traits: ["Symmetry"])),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Symmetry"])),
            ]
        ),
        .testTarget(
            name: "Symmetry Dimension Tests",
            dependencies: [
                .target(name: "Symmetry Dimension"),
                .target(name: "Numeric"),
                .product(name: "Symmetry", package: "symmetry", condition: .when(traits: ["Symmetry"])),
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Symmetry"])),
                .product(name: "Angle", package: "angle", condition: .when(traits: ["Symmetry"])),
                .product(name: "Scale", package: "scale", condition: .when(traits: ["Symmetry"])),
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
            .enableExperimentalFeature("Extern"),
            .treatAllWarnings(as: .error),
        ]
}
