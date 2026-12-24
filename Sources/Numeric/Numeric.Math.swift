import Numeric_Shims

extension Numeric {

    public enum Math {}
}

extension Numeric.Math {
    @usableFromInline
    internal static func exp(_ x: Float) -> Float {
        #if SHADER
            shaderExp(x)
        #else
            Float(Exponential.exp(Double(x)))
        #endif
    }

    @usableFromInline
    internal static func expm1(_ x: Float) -> Float {
        #if SHADER
            shaderExp(x) - 1
        #else
            shim_expm1f(x)
        #endif
    }

    @usableFromInline
    internal static func log(_ x: Float) -> Float { Float(Logarithm.log(Double(x))) }

    @usableFromInline
    internal static func log1p(_ x: Float) -> Float { shim_log1pf(x) }

    @usableFromInline
    internal static func log2(_ x: Float) -> Float { shim_log2f(x) }

    @usableFromInline
    internal static func log10(_ x: Float) -> Float { shim_log10f(x) }

    @usableFromInline
    internal static func sin(_ x: Float) -> Float {
        #if SHADER
            shaderSin(x)
        #else
            Float(Trigonometric.sin(Double(x)))
        #endif
    }

    @usableFromInline
    internal static func cos(_ x: Float) -> Float {
        #if SHADER
            shaderCos(x)
        #else
            Float(Trigonometric.cos(Double(x)))
        #endif
    }

    @usableFromInline
    internal static func tan(_ x: Float) -> Float { shim_tanf(x) }

    @usableFromInline
    internal static func asin(_ x: Float) -> Float { shim_asinf(x) }

    @usableFromInline
    internal static func acos(_ x: Float) -> Float { shim_acosf(x) }

    @usableFromInline
    internal static func atan(_ x: Float) -> Float { shim_atanf(x) }

    @usableFromInline
    internal static func atan2(_ y: Float, _ x: Float) -> Float {
        #if SHADER
            shaderAtan2(y, x)
        #else
            shim_atan2f(y, x)
        #endif
    }

    @usableFromInline
    internal static func sinh(_ x: Float) -> Float { shim_sinhf(x) }

    @usableFromInline
    internal static func cosh(_ x: Float) -> Float { shim_coshf(x) }

    @usableFromInline
    internal static func tanh(_ x: Float) -> Float { shim_tanhf(x) }

    @usableFromInline
    internal static func asinh(_ x: Float) -> Float { shim_asinhf(x) }

    @usableFromInline
    internal static func acosh(_ x: Float) -> Float { shim_acoshf(x) }

    @usableFromInline
    internal static func atanh(_ x: Float) -> Float { shim_atanhf(x) }

    @usableFromInline
    internal static func pow(_ x: Float, _ y: Float) -> Float {
        #if SHADER
            shaderPow(x, y)
        #else
            shim_powf(x, y)
        #endif
    }

    @usableFromInline
    internal static func sqrt(_ x: Float) -> Float { x.squareRoot() }

    @usableFromInline
    internal static func cbrt(_ x: Float) -> Float { shim_cbrtf(x) }

    @usableFromInline
    internal static func root(_ x: Float, _ n: Int) -> Float {

        guard x >= 0 || n % 2 != 0 else { return .nan }

        if n == 3 { return shim_cbrtf(x) }

        return Float(signOf: x, magnitudeOf: shim_powf(x.magnitude, 1 / Float(n)))
    }

    @usableFromInline
    internal static func hypot(_ x: Float, _ y: Float) -> Float { shim_hypotf(x, y) }

    @usableFromInline
    internal static func exp2(_ x: Float) -> Float { shim_exp2f(x) }

    @usableFromInline
    internal static func exp10(_ x: Float) -> Float { shim_exp10f(x) }

    @usableFromInline
    internal static func erf(_ x: Float) -> Float { shim_erff(x) }

    @usableFromInline
    internal static func erfc(_ x: Float) -> Float { shim_erfcf(x) }

    @usableFromInline
    internal static func tgamma(_ x: Float) -> Float { shim_tgammaf(x) }

    @usableFromInline
    internal static func lgamma(_ x: Float) -> Float { shim_lgammaf(x) }
}

extension Numeric.Math {
    @usableFromInline
    internal static func exp(_ x: Double) -> Double { Exponential.exp(x) }

    @usableFromInline
    internal static func expm1(_ x: Double) -> Double { shim_expm1(x) }

    @usableFromInline
    internal static func log(_ x: Double) -> Double { Logarithm.log(x) }

    @usableFromInline
    internal static func log1p(_ x: Double) -> Double { shim_log1p(x) }

    @usableFromInline
    internal static func log2(_ x: Double) -> Double { shim_log2(x) }

    @usableFromInline
    internal static func log10(_ x: Double) -> Double { shim_log10(x) }

    @usableFromInline
    internal static func sin(_ x: Double) -> Double { Trigonometric.sin(x) }

    @usableFromInline
    internal static func cos(_ x: Double) -> Double { Trigonometric.cos(x) }

    @usableFromInline
    internal static func tan(_ x: Double) -> Double { shim_tan(x) }

    @usableFromInline
    internal static func asin(_ x: Double) -> Double { shim_asin(x) }

    @usableFromInline
    internal static func acos(_ x: Double) -> Double { shim_acos(x) }

    @usableFromInline
    internal static func atan(_ x: Double) -> Double { shim_atan(x) }

    @usableFromInline
    internal static func atan2(_ y: Double, _ x: Double) -> Double { shim_atan2(y, x) }

    @usableFromInline
    internal static func sinh(_ x: Double) -> Double { shim_sinh(x) }

    @usableFromInline
    internal static func cosh(_ x: Double) -> Double { shim_cosh(x) }

    @usableFromInline
    internal static func tanh(_ x: Double) -> Double { shim_tanh(x) }

    @usableFromInline
    internal static func asinh(_ x: Double) -> Double { shim_asinh(x) }

    @usableFromInline
    internal static func acosh(_ x: Double) -> Double { shim_acosh(x) }

    @usableFromInline
    internal static func atanh(_ x: Double) -> Double { shim_atanh(x) }

    @usableFromInline
    internal static func pow(_ x: Double, _ y: Double) -> Double { shim_pow(x, y) }

    @usableFromInline
    internal static func sqrt(_ x: Double) -> Double { x.squareRoot() }

    @usableFromInline
    internal static func cbrt(_ x: Double) -> Double { shim_cbrt(x) }

    @usableFromInline
    internal static func root(_ x: Double, _ n: Int) -> Double {

        guard x >= 0 || n % 2 != 0 else { return .nan }

        if n == 3 { return shim_cbrt(x) }

        return Double(signOf: x, magnitudeOf: shim_pow(x.magnitude, 1 / Double(n)))
    }

    @usableFromInline
    internal static func hypot(_ x: Double, _ y: Double) -> Double { shim_hypot(x, y) }

    @usableFromInline
    internal static func exp2(_ x: Double) -> Double { shim_exp2(x) }

    @usableFromInline
    internal static func exp10(_ x: Double) -> Double { shim_exp10(x) }

    @usableFromInline
    internal static func erf(_ x: Double) -> Double { shim_erf(x) }

    @usableFromInline
    internal static func erfc(_ x: Double) -> Double { shim_erfc(x) }

    @usableFromInline
    internal static func tgamma(_ x: Double) -> Double { shim_tgamma(x) }

    @usableFromInline
    internal static func lgamma(_ x: Double) -> Double { shim_lgamma(x) }
}

#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension Numeric.Math {
        @usableFromInline
        internal static func exp(_ x: Float16) -> Float16 { Float16(exp(Double(x))) }

        @usableFromInline
        internal static func expm1(_ x: Float16) -> Float16 { Float16(expm1(Double(x))) }

        @usableFromInline
        internal static func log(_ x: Float16) -> Float16 { Float16(log(Double(x))) }

        @usableFromInline
        internal static func log1p(_ x: Float16) -> Float16 { Float16(log1p(Double(x))) }

        @usableFromInline
        internal static func log2(_ x: Float16) -> Float16 { Float16(log2(Double(x))) }

        @usableFromInline
        internal static func log10(_ x: Float16) -> Float16 { Float16(log10(Double(x))) }

        @usableFromInline
        internal static func sin(_ x: Float16) -> Float16 { Float16(sin(Double(x))) }

        @usableFromInline
        internal static func cos(_ x: Float16) -> Float16 { Float16(cos(Double(x))) }

        @usableFromInline
        internal static func tan(_ x: Float16) -> Float16 { Float16(tan(Double(x))) }

        @usableFromInline
        internal static func asin(_ x: Float16) -> Float16 { Float16(asin(Double(x))) }

        @usableFromInline
        internal static func acos(_ x: Float16) -> Float16 { Float16(acos(Double(x))) }

        @usableFromInline
        internal static func atan(_ x: Float16) -> Float16 { Float16(atan(Double(x))) }

        @usableFromInline
        internal static func sinh(_ x: Float16) -> Float16 { Float16(sinh(Double(x))) }

        @usableFromInline
        internal static func cosh(_ x: Float16) -> Float16 { Float16(cosh(Double(x))) }

        @usableFromInline
        internal static func tanh(_ x: Float16) -> Float16 { Float16(tanh(Double(x))) }

        @usableFromInline
        internal static func asinh(_ x: Float16) -> Float16 { Float16(asinh(Double(x))) }

        @usableFromInline
        internal static func acosh(_ x: Float16) -> Float16 { Float16(acosh(Double(x))) }

        @usableFromInline
        internal static func atanh(_ x: Float16) -> Float16 { Float16(atanh(Double(x))) }

        @usableFromInline
        internal static func cbrt(_ x: Float16) -> Float16 { Float16(cbrt(Double(x))) }

        @usableFromInline
        internal static func exp2(_ x: Float16) -> Float16 { Float16(exp2(Double(x))) }

        @usableFromInline
        internal static func exp10(_ x: Float16) -> Float16 { Float16(exp10(Double(x))) }

        @usableFromInline
        internal static func erf(_ x: Float16) -> Float16 { Float16(erf(Double(x))) }

        @usableFromInline
        internal static func erfc(_ x: Float16) -> Float16 { Float16(erfc(Double(x))) }

        @usableFromInline
        internal static func tgamma(_ x: Float16) -> Float16 { Float16(tgamma(Double(x))) }

        @usableFromInline
        internal static func lgamma(_ x: Float16) -> Float16 { Float16(lgamma(Double(x))) }

        @usableFromInline
        internal static func sqrt(_ x: Float16) -> Float16 { x.squareRoot() }

        @usableFromInline
        internal static func atan2(_ y: Float16, _ x: Float16) -> Float16 {
            Float16(atan2(Double(y), Double(x)))
        }

        @usableFromInline
        internal static func pow(_ x: Float16, _ y: Float16) -> Float16 {
            Float16(pow(Double(x), Double(y)))
        }

        @usableFromInline
        internal static func hypot(_ x: Float16, _ y: Float16) -> Float16 {
            Float16(hypot(Double(x), Double(y)))
        }

        @usableFromInline
        internal static func root(_ x: Float16, _ n: Int) -> Float16 {
            Float16(root(Double(x), n))
        }
    }
#endif

#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    extension Numeric.Math {
        @usableFromInline
        internal static func exp(_ x: Float80) -> Float80 { shim_expl(x) }

        @usableFromInline
        internal static func expm1(_ x: Float80) -> Float80 { shim_expm1l(x) }

        @usableFromInline
        internal static func log(_ x: Float80) -> Float80 { shim_logl(x) }

        @usableFromInline
        internal static func log1p(_ x: Float80) -> Float80 { shim_log1pl(x) }

        @usableFromInline
        internal static func log2(_ x: Float80) -> Float80 { shim_log2l(x) }

        @usableFromInline
        internal static func log10(_ x: Float80) -> Float80 { shim_log10l(x) }

        @usableFromInline
        internal static func sin(_ x: Float80) -> Float80 { shim_sinl(x) }

        @usableFromInline
        internal static func cos(_ x: Float80) -> Float80 { shim_cosl(x) }

        @usableFromInline
        internal static func tan(_ x: Float80) -> Float80 { shim_tanl(x) }

        @usableFromInline
        internal static func asin(_ x: Float80) -> Float80 { shim_asinl(x) }

        @usableFromInline
        internal static func acos(_ x: Float80) -> Float80 { shim_acosl(x) }

        @usableFromInline
        internal static func atan(_ x: Float80) -> Float80 { shim_atanl(x) }

        @usableFromInline
        internal static func sinh(_ x: Float80) -> Float80 { shim_sinhl(x) }

        @usableFromInline
        internal static func cosh(_ x: Float80) -> Float80 { shim_coshl(x) }

        @usableFromInline
        internal static func tanh(_ x: Float80) -> Float80 { shim_tanhl(x) }

        @usableFromInline
        internal static func asinh(_ x: Float80) -> Float80 { shim_asinhl(x) }

        @usableFromInline
        internal static func acosh(_ x: Float80) -> Float80 { shim_acoshl(x) }

        @usableFromInline
        internal static func atanh(_ x: Float80) -> Float80 { shim_atanhl(x) }

        @usableFromInline
        internal static func cbrt(_ x: Float80) -> Float80 { shim_cbrtl(x) }

        @usableFromInline
        internal static func exp2(_ x: Float80) -> Float80 { shim_exp2l(x) }

        @usableFromInline
        internal static func exp10(_ x: Float80) -> Float80 { shim_exp10l(x) }

        @usableFromInline
        internal static func erf(_ x: Float80) -> Float80 { shim_erfl(x) }

        @usableFromInline
        internal static func erfc(_ x: Float80) -> Float80 { shim_erfcl(x) }

        @usableFromInline
        internal static func tgamma(_ x: Float80) -> Float80 { shim_tgammal(x) }

        @usableFromInline
        internal static func lgamma(_ x: Float80) -> Float80 { shim_lgammal(x) }

        @usableFromInline
        internal static func sqrt(_ x: Float80) -> Float80 { shim_sqrtl(x) }

        @usableFromInline
        internal static func atan2(_ y: Float80, _ x: Float80) -> Float80 {
            shim_atan2l(y, x)
        }

        @usableFromInline
        internal static func pow(_ x: Float80, _ y: Float80) -> Float80 {
            shim_powl(x, y)
        }

        @usableFromInline
        internal static func hypot(_ x: Float80, _ y: Float80) -> Float80 {
            shim_hypotl(x, y)
        }

        @usableFromInline
        internal static func root(_ x: Float80, _ n: Int) -> Float80 {
            guard x >= 0 || n % 2 != 0 else { return .nan }

            if n == 3 { return shim_cbrtl(x) }

            return Float80(signOf: x, magnitudeOf: shim_powl(x.magnitude, 1 / Float80(n)))
        }
    }
#endif
