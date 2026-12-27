#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    extension Numeric.Math.Accessor where T == Float80 {

        @inlinable
        public func exp(_ x: Float80) -> Float80 { Numeric.Math.exp(x) }

        @inlinable
        public func expm1(_ x: Float80) -> Float80 { Numeric.Math.expm1(x) }

        @inlinable
        public func exp2(_ x: Float80) -> Float80 { Numeric.Math.exp2(x) }

        @inlinable
        public func exp10(_ x: Float80) -> Float80 { Numeric.Math.exp10(x) }

        @inlinable
        public func log(_ x: Float80) -> Float80 { Numeric.Math.log(x) }

        @inlinable
        public func log1p(_ x: Float80) -> Float80 { Numeric.Math.log1p(x) }

        @inlinable
        public func log2(_ x: Float80) -> Float80 { Numeric.Math.log2(x) }

        @inlinable
        public func log10(_ x: Float80) -> Float80 { Numeric.Math.log10(x) }

        @inlinable
        public func pow(_ x: Float80, _ y: Float80) -> Float80 { Numeric.Math.pow(x, y) }

        @inlinable
        public func sqrt(_ x: Float80) -> Float80 { Numeric.Math.sqrt(x) }

        @inlinable
        public func cbrt(_ x: Float80) -> Float80 { Numeric.Math.cbrt(x) }

        @inlinable
        public func hypot(_ x: Float80, _ y: Float80) -> Float80 { Numeric.Math.hypot(x, y) }

        @inlinable
        public func root<Degree: BinaryInteger>(_ x: Float80, _ n: Degree) -> Float80 { Numeric.Math.root(x, Int(clamping: n)) }

        @inlinable
        public func sin(_ x: Float80) -> Float80 { Numeric.Math.sin(x) }

        @inlinable
        public func cos(_ x: Float80) -> Float80 { Numeric.Math.cos(x) }

        @inlinable
        public func tan(_ x: Float80) -> Float80 { Numeric.Math.tan(x) }

        @inlinable
        public func asin(_ x: Float80) -> Float80 { Numeric.Math.asin(x) }

        @inlinable
        public func acos(_ x: Float80) -> Float80 { Numeric.Math.acos(x) }

        @inlinable
        public func atan(_ x: Float80) -> Float80 { Numeric.Math.atan(x) }

        @inlinable
        public func atan2(_ y: Float80, _ x: Float80) -> Float80 { Numeric.Math.atan2(y, x) }

        @inlinable
        public func sinh(_ x: Float80) -> Float80 { Numeric.Math.sinh(x) }

        @inlinable
        public func cosh(_ x: Float80) -> Float80 { Numeric.Math.cosh(x) }

        @inlinable
        public func tanh(_ x: Float80) -> Float80 { Numeric.Math.tanh(x) }

        @inlinable
        public func asinh(_ x: Float80) -> Float80 { Numeric.Math.asinh(x) }

        @inlinable
        public func acosh(_ x: Float80) -> Float80 { Numeric.Math.acosh(x) }

        @inlinable
        public func atanh(_ x: Float80) -> Float80 { Numeric.Math.atanh(x) }

        @inlinable
        public func erf(_ x: Float80) -> Float80 { Numeric.Math.erf(x) }

        @inlinable
        public func erfc(_ x: Float80) -> Float80 { Numeric.Math.erfc(x) }

        @inlinable
        public func tgamma(_ x: Float80) -> Float80 { Numeric.Math.tgamma(x) }

        @inlinable
        public func lgamma(_ x: Float80) -> Float80 { Numeric.Math.lgamma(x) }

        @inlinable
        public func sign(gamma x: Float80) -> FloatingPointSign {
            if x.isNaN { return .plus }
            if x >= 0 { return .plus }
            let truncated = x.rounded(.towardZero)
            if truncated == x { return .plus }
            return (truncated / 2).rounded(.towardZero) * 2 == truncated ? .minus : .plus
        }
    }
#endif
