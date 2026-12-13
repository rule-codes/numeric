extension Numeric.Math.Accessor where T == Double {

    @inlinable
    public func exp(_ x: Double) -> Double { Numeric.Math.exp(x) }

    @inlinable
    public func expm1(_ x: Double) -> Double { Numeric.Math.expm1(x) }

    @inlinable
    public func exp2(_ x: Double) -> Double { Numeric.Math.exp2(x) }

    @inlinable
    public func log(_ x: Double) -> Double { Numeric.Math.log(x) }

    @inlinable
    public func log1p(_ x: Double) -> Double { Numeric.Math.log1p(x) }

    @inlinable
    public func log2(_ x: Double) -> Double { Numeric.Math.log2(x) }

    @inlinable
    public func log10(_ x: Double) -> Double { Numeric.Math.log10(x) }

    @inlinable
    public func pow(_ x: Double, _ y: Double) -> Double { Numeric.Math.pow(x, y) }

    @inlinable
    public func sqrt(_ x: Double) -> Double { Numeric.Math.sqrt(x) }

    @inlinable
    public func cbrt(_ x: Double) -> Double { Numeric.Math.cbrt(x) }

    @inlinable
    public func hypot(_ x: Double, _ y: Double) -> Double { Numeric.Math.hypot(x, y) }

    @inlinable
    public func root<Degree: BinaryInteger>(_ x: Double, _ n: Degree) -> Double { Numeric.Math.root(x, Int(clamping: n)) }

    @inlinable
    public func sin(_ x: Double) -> Double { Numeric.Math.sin(x) }

    @inlinable
    public func cos(_ x: Double) -> Double { Numeric.Math.cos(x) }

    @inlinable
    public func tan(_ x: Double) -> Double { Numeric.Math.tan(x) }

    @inlinable
    public func asin(_ x: Double) -> Double { Numeric.Math.asin(x) }

    @inlinable
    public func acos(_ x: Double) -> Double { Numeric.Math.acos(x) }

    @inlinable
    public func atan(_ x: Double) -> Double { Numeric.Math.atan(x) }

    @inlinable
    public func atan2(_ y: Double, _ x: Double) -> Double { Numeric.Math.atan2(y, x) }

    @inlinable
    public func sinh(_ x: Double) -> Double { Numeric.Math.sinh(x) }

    @inlinable
    public func cosh(_ x: Double) -> Double { Numeric.Math.cosh(x) }

    @inlinable
    public func tanh(_ x: Double) -> Double { Numeric.Math.tanh(x) }

    @inlinable
    public func asinh(_ x: Double) -> Double { Numeric.Math.asinh(x) }

    @inlinable
    public func acosh(_ x: Double) -> Double { Numeric.Math.acosh(x) }

    @inlinable
    public func atanh(_ x: Double) -> Double { Numeric.Math.atanh(x) }

    @inlinable
    public func erf(_ x: Double) -> Double { Numeric.Math.erf(x) }

    @inlinable
    public func erfc(_ x: Double) -> Double { Numeric.Math.erfc(x) }

    @inlinable
    public func tgamma(_ x: Double) -> Double { Numeric.Math.tgamma(x) }

}

extension Numeric.Math.Accessor where T == Double {

    @inlinable
    public func lgamma(_ x: Double) -> Double { Numeric.Math.lgamma(x) }
}

extension Numeric.Math.Accessor where T == Double {

    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: mirrors swift-numerics RealFunctions.signGamma(_:), the companion of lgamma; libm has no function by another name.
    public func signGamma(_ x: Double) -> FloatingPointSign {
        if x.isNaN { return .plus }
        if x >= 0 { return .plus }
        let truncated = x.rounded(.towardZero)
        if truncated == x { return .plus }
        return truncated.truncatingRemainder(dividingBy: 2) == 0 ? .minus : .plus
    }
}
