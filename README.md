# numeric

Use this package when you need elementary functions on Float, Double and Float16 without Foundation (reach them through Numeric.Math.Accessor<T>, as Double.math, or generically through Numeric.Transcendental), the smoothstep curve through the same accessor (Double.math.smoothstep(s)), integer arithmetic that reports overflow as nil...

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/numeric", branch: "main")`
- `.product(name: "Numeric", package: "numeric")`
- `.product(name: "Numeric Symmetry", package: "numeric")`, which needs `traits: ["Symmetry"]` on the `.package` line

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Numeric` (library)
- `Numeric Symmetry` (library)

## Traits

- `Finite`
- `Complex`
- `Symmetry`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Numeric

- `Int.Saturating` (struct)
- `Numeric` (enum)
- `Numeric.Augmented` (enum)
- `Numeric.Crossing` (enum)
- `Numeric.Integer` (typealias)
- `Numeric.Math` (enum)
- `Numeric.Math.Accessor` (struct)
- `Numeric.Protocol` (typealias)
- `Numeric.Quantized` (typealias)
- `Numeric.Relaxed` (enum)
- `Numeric.Rounding` (typealias)
- `Numeric.Sign` (enum)
- `Numeric.Sign.Value` (typealias)
- `Numeric.Ternary` (enum)
- `Numeric.Ternary.Value` (typealias)
- `Numeric.Transcendental` (protocol)
