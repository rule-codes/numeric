#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    public import Exponential
    public import Trigonometry
    import Numeric_Shims

    extension Swift::Float80: Numeric.Transcendental {
        @inlinable public static func _erf(_ x: Float80) -> Float80 { Numeric.Math.erf(x) }

        @inlinable public static func _erfc(_ x: Float80) -> Float80 { Numeric.Math.erfc(x) }

        @inlinable public static func _tgamma(_ x: Float80) -> Float80 { Numeric.Math.tgamma(x) }

        @inlinable public static func _lgamma(_ x: Float80) -> Float80 { Numeric.Math.lgamma(x) }

        @inlinable public static func _sign(gamma x: Float80) -> FloatingPointSign { math.sign(gamma: x) }

        @inlinable public static func _sin(_ x: Float80) -> Float80 { Numeric.Math.sin(x) }

        @inlinable public static func _cos(_ x: Float80) -> Float80 { Numeric.Math.cos(x) }

        @inlinable public static func _tan(_ x: Float80) -> Float80 { Numeric.Math.tan(x) }

        @inlinable public static func _asin(_ x: Float80) -> Float80 { Numeric.Math.asin(x) }

        @inlinable public static func _acos(_ x: Float80) -> Float80 { Numeric.Math.acos(x) }

        @inlinable public static func _atan(_ x: Float80) -> Float80 { Numeric.Math.atan(x) }

        @inlinable public static func _atan2(_ y: Float80, _ x: Float80) -> Float80 {
            Numeric.Math.atan2(y, x)
        }

        @inlinable public static func _sinh(_ x: Float80) -> Float80 { Numeric.Math.sinh(x) }

        @inlinable public static func _cosh(_ x: Float80) -> Float80 { Numeric.Math.cosh(x) }

        @inlinable public static func _tanh(_ x: Float80) -> Float80 { Numeric.Math.tanh(x) }

        @inlinable public static func _asinh(_ x: Float80) -> Float80 { Numeric.Math.asinh(x) }

        @inlinable public static func _acosh(_ x: Float80) -> Float80 { Numeric.Math.acosh(x) }

        @inlinable public static func _atanh(_ x: Float80) -> Float80 { Numeric.Math.atanh(x) }

        @inlinable public static func _exp(_ x: Float80) -> Float80 { Numeric.Math.exp(x) }

        @inlinable public static func _expm1(_ x: Float80) -> Float80 { Numeric.Math.expm1(x) }

        @inlinable public static func _exp2(_ x: Float80) -> Float80 { Numeric.Math.exp2(x) }

        @inlinable public static func _log(_ x: Float80) -> Float80 { Numeric.Math.log(x) }

        @inlinable public static func _log1p(_ x: Float80) -> Float80 { Numeric.Math.log1p(x) }

        @inlinable public static func _log2(_ x: Float80) -> Float80 { Numeric.Math.log2(x) }

        @inlinable public static func _log10(_ x: Float80) -> Float80 { Numeric.Math.log10(x) }

        @inlinable public static func _pow(_ x: Float80, _ y: Float80) -> Float80 { Numeric.Math.pow(x, y) }

        @inlinable public static func _sqrt(_ x: Float80) -> Float80 { Numeric.Math.sqrt(x) }

        @inlinable public static func _cbrt(_ x: Float80) -> Float80 { Numeric.Math.cbrt(x) }

        @inlinable public static func _hypot(_ x: Float80, _ y: Float80) -> Float80 {
            Numeric.Math.hypot(x, y)
        }
    }

    extension Swift::Float80 {

        @inlinable
        public static var math: Numeric.Math.Accessor<Float80> { .init() }
    }
#endif
