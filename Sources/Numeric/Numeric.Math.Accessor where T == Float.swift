extension Numeric.Math.Accessor where T == Float {

    @inlinable
    public func exp(_ x: Float) -> Float { Numeric.Math.exp(x) }

    @inlinable
    public func expm1(_ x: Float) -> Float { Numeric.Math.expm1(x) }

    @inlinable
    public func exp2(_ x: Float) -> Float { Numeric.Math.exp2(x) }

    @inlinable
    public func log(_ x: Float) -> Float { Numeric.Math.log(x) }

    @inlinable
    public func log1p(_ x: Float) -> Float { Numeric.Math.log1p(x) }

    @inlinable
    public func log2(_ x: Float) -> Float { Numeric.Math.log2(x) }

    @inlinable
    public func log10(_ x: Float) -> Float { Numeric.Math.log10(x) }

    @inlinable
    public func pow(_ x: Float, _ y: Float) -> Float { Numeric.Math.pow(x, y) }

    @inlinable
    public func sqrt(_ x: Float) -> Float { Numeric.Math.sqrt(x) }

    @inlinable
    public func cbrt(_ x: Float) -> Float { Numeric.Math.cbrt(x) }

    @inlinable
    public func hypot(_ x: Float, _ y: Float) -> Float { Numeric.Math.hypot(x, y) }

    @inlinable
    public func root<Degree: BinaryInteger>(_ x: Float, _ n: Degree) -> Float { Numeric.Math.root(x, Int(clamping: n)) }

    @inlinable
    public func sin(_ x: Float) -> Float { Numeric.Math.sin(x) }

    @inlinable
    public func cos(_ x: Float) -> Float { Numeric.Math.cos(x) }

    @inlinable
    public func tan(_ x: Float) -> Float { Numeric.Math.tan(x) }

    @inlinable
    public func asin(_ x: Float) -> Float { Numeric.Math.asin(x) }

    @inlinable
    public func acos(_ x: Float) -> Float { Numeric.Math.acos(x) }

    @inlinable
    public func atan(_ x: Float) -> Float { Numeric.Math.atan(x) }

    @inlinable
    public func atan2(_ y: Float, _ x: Float) -> Float { Numeric.Math.atan2(y, x) }

    @inlinable
    public func sinh(_ x: Float) -> Float { Numeric.Math.sinh(x) }

    @inlinable
    public func cosh(_ x: Float) -> Float { Numeric.Math.cosh(x) }

    @inlinable
    public func tanh(_ x: Float) -> Float { Numeric.Math.tanh(x) }

    @inlinable
    public func asinh(_ x: Float) -> Float { Numeric.Math.asinh(x) }

    @inlinable
    public func acosh(_ x: Float) -> Float { Numeric.Math.acosh(x) }

    @inlinable
    public func atanh(_ x: Float) -> Float { Numeric.Math.atanh(x) }

    @inlinable
    public func erf(_ x: Float) -> Float { Numeric.Math.erf(x) }

    @inlinable
    public func erfc(_ x: Float) -> Float { Numeric.Math.erfc(x) }

    @inlinable
    public func tgamma(_ x: Float) -> Float { Numeric.Math.tgamma(x) }

}

extension Numeric.Math.Accessor where T == Float {

    @inlinable
    public func lgamma(_ x: Float) -> Float { Numeric.Math.lgamma(x) }
}

extension Numeric.Math.Accessor where T == Float {

    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: mirrors swift-numerics RealFunctions.signGamma(_:), the companion of lgamma; libm has no function by another name.
    public func signGamma(_ x: Float) -> FloatingPointSign {
        if x.isNaN { return .plus }
        if x >= 0 { return .plus }
        let truncated = x.rounded(.towardZero)
        if truncated == x { return .plus }
        return truncated.truncatingRemainder(dividingBy: 2) == 0 ? .minus : .plus
    }
}
