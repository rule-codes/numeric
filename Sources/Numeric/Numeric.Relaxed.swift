public import Numeric_Shims

extension Numeric {

    public enum Relaxed {}
}

extension Numeric.Relaxed {

    @inlinable
    public static func sum(_ a: Double, _ b: Double) -> Double {
        shim_relaxed_add(a, b)
    }

    @inlinable
    public static func product(_ a: Double, _ b: Double) -> Double {
        shim_relaxed_mul(a, b)
    }

    @inlinable
    public static func multiply(_ a: Double, _ b: Double, add c: Double) -> Double {
        sum(c, product(a, b))
    }
}

extension Numeric.Relaxed {

    @inlinable
    public static func sum(_ a: Float, _ b: Float) -> Float {
        shim_relaxed_addf(a, b)
    }

    @inlinable
    public static func product(_ a: Float, _ b: Float) -> Float {
        shim_relaxed_mulf(a, b)
    }

    @inlinable
    public static func multiply(_ a: Float, _ b: Float, add c: Float) -> Float {
        sum(c, product(a, b))
    }
}

#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension Numeric.Relaxed {

        @inlinable
        public static func sum(_ a: Float16, _ b: Float16) -> Float16 {
            #if arch(wasm32)
                a + b
            #else
                shim_relaxed_addf16(a, b)
            #endif
        }

        @inlinable
        public static func product(_ a: Float16, _ b: Float16) -> Float16 {
            #if arch(wasm32)
                a * b
            #else
                shim_relaxed_mulf16(a, b)
            #endif
        }

        @inlinable
        public static func multiply(_ a: Float16, _ b: Float16, add c: Float16) -> Float16 {
            sum(c, product(a, b))
        }
    }
#endif

#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    extension Numeric.Relaxed {

        @inlinable
        public static func sum(_ a: Float80, _ b: Float80) -> Float80 {
            shim_relaxed_addl(a, b)
        }

        @inlinable
        public static func product(_ a: Float80, _ b: Float80) -> Float80 {
            shim_relaxed_mull(a, b)
        }

        @inlinable
        public static func multiply(_ a: Float80, _ b: Float80, add c: Float80) -> Float80 {
            sum(c, product(a, b))
        }
    }
#endif

#if Complex
    public import Complex

    extension Numeric.Relaxed {

        @inlinable
        public static func sum(
            _ a: Complex.Number<Double>,
            _ b: Complex.Number<Double>
        ) -> Complex.Number<Double> {
            Complex.Number(
                Self.sum(a.real.value, b.real.value),
                Self.sum(a.imaginary.value, b.imaginary.value)
            )
        }

        @inlinable
        public static func product(
            _ a: Complex.Number<Double>,
            _ b: Complex.Number<Double>
        ) -> Complex.Number<Double> {

            Complex.Number(
                Self.sum(
                    Self.product(a.real.value, b.real.value),
                    -Self.product(a.imaginary.value, b.imaginary.value)
                ),
                Self.sum(
                    Self.product(a.real.value, b.imaginary.value),
                    Self.product(a.imaginary.value, b.real.value)
                )
            )
        }

        @inlinable
        public static func multiply(
            _ a: Complex.Number<Double>,
            _ b: Complex.Number<Double>,
            add c: Complex.Number<Double>
        ) -> Complex.Number<Double> {
            sum(product(a, b), c)
        }

        @inlinable
        public static func product(
            _ z: Complex.Number<Double>,
            _ s: Double
        ) -> Complex.Number<Double> {
            Complex.Number(
                Self.product(z.real.value, s),
                Self.product(z.imaginary.value, s)
            )
        }

        @inlinable
        public static func product(
            _ s: Double,
            _ z: Complex.Number<Double>
        ) -> Complex.Number<Double> {
            product(z, s)
        }
    }

    extension Numeric.Relaxed {

        @inlinable
        public static func sum(
            _ a: Complex.Number<Float>,
            _ b: Complex.Number<Float>
        ) -> Complex.Number<Float> {
            Complex.Number(
                Self.sum(a.real.value, b.real.value),
                Self.sum(a.imaginary.value, b.imaginary.value)
            )
        }

        @inlinable
        public static func product(
            _ a: Complex.Number<Float>,
            _ b: Complex.Number<Float>
        ) -> Complex.Number<Float> {
            Complex.Number(
                Self.sum(
                    Self.product(a.real.value, b.real.value),
                    -Self.product(a.imaginary.value, b.imaginary.value)
                ),
                Self.sum(
                    Self.product(a.real.value, b.imaginary.value),
                    Self.product(a.imaginary.value, b.real.value)
                )
            )
        }

        @inlinable
        public static func multiply(
            _ a: Complex.Number<Float>,
            _ b: Complex.Number<Float>,
            add c: Complex.Number<Float>
        ) -> Complex.Number<Float> {
            sum(product(a, b), c)
        }

        @inlinable
        public static func product(
            _ z: Complex.Number<Float>,
            _ s: Float
        ) -> Complex.Number<Float> {
            Complex.Number(
                Self.product(z.real.value, s),
                Self.product(z.imaginary.value, s)
            )
        }

        @inlinable
        public static func product(
            _ s: Float,
            _ z: Complex.Number<Float>
        ) -> Complex.Number<Float> {
            product(z, s)
        }
    }
#endif
