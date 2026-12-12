#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Numeric
    import Testing

    extension Allocations {
        static let double = 0.375
        static let float: Float = 0.375

        @Test
        func `Numeric Math Accessor exp by hand`() {
            Self.record("Numeric.Math.Accessor.exp(_:)", expected: 0) {
                Benchmark.consume(Double.math.exp(Self.double))
                Benchmark.consume(Float.math.exp(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor expm1 by hand`() {
            Self.record("Numeric.Math.Accessor.expm1(_:)", expected: 0) {
                Benchmark.consume(Double.math.expm1(Self.double))
                Benchmark.consume(Float.math.expm1(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor exp2 by hand`() {
            Self.record("Numeric.Math.Accessor.exp2(_:)", expected: 0) {
                Benchmark.consume(Double.math.exp2(Self.double))
                Benchmark.consume(Float.math.exp2(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor log by hand`() {
            Self.record("Numeric.Math.Accessor.log(_:)", expected: 0) {
                Benchmark.consume(Double.math.log(Self.double))
                Benchmark.consume(Float.math.log(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor log1p by hand`() {
            Self.record("Numeric.Math.Accessor.log1p(_:)", expected: 0) {
                Benchmark.consume(Double.math.log1p(Self.double))
                Benchmark.consume(Float.math.log1p(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor log2 by hand`() {
            Self.record("Numeric.Math.Accessor.log2(_:)", expected: 0) {
                Benchmark.consume(Double.math.log2(Self.double))
                Benchmark.consume(Float.math.log2(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor log10 by hand`() {
            Self.record("Numeric.Math.Accessor.log10(_:)", expected: 0) {
                Benchmark.consume(Double.math.log10(Self.double))
                Benchmark.consume(Float.math.log10(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor sqrt by hand`() {
            Self.record("Numeric.Math.Accessor.sqrt(_:)", expected: 0) {
                Benchmark.consume(Double.math.sqrt(Self.double))
                Benchmark.consume(Float.math.sqrt(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor cbrt by hand`() {
            Self.record("Numeric.Math.Accessor.cbrt(_:)", expected: 0) {
                Benchmark.consume(Double.math.cbrt(Self.double))
                Benchmark.consume(Float.math.cbrt(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor sin by hand`() {
            Self.record("Numeric.Math.Accessor.sin(_:)", expected: 0) {
                Benchmark.consume(Double.math.sin(Self.double))
                Benchmark.consume(Float.math.sin(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor cos by hand`() {
            Self.record("Numeric.Math.Accessor.cos(_:)", expected: 0) {
                Benchmark.consume(Double.math.cos(Self.double))
                Benchmark.consume(Float.math.cos(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor tan by hand`() {
            Self.record("Numeric.Math.Accessor.tan(_:)", expected: 0) {
                Benchmark.consume(Double.math.tan(Self.double))
                Benchmark.consume(Float.math.tan(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor asin by hand`() {
            Self.record("Numeric.Math.Accessor.asin(_:)", expected: 0) {
                Benchmark.consume(Double.math.asin(Self.double))
                Benchmark.consume(Float.math.asin(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor acos by hand`() {
            Self.record("Numeric.Math.Accessor.acos(_:)", expected: 0) {
                Benchmark.consume(Double.math.acos(Self.double))
                Benchmark.consume(Float.math.acos(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor atan by hand`() {
            Self.record("Numeric.Math.Accessor.atan(_:)", expected: 0) {
                Benchmark.consume(Double.math.atan(Self.double))
                Benchmark.consume(Float.math.atan(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor sinh by hand`() {
            Self.record("Numeric.Math.Accessor.sinh(_:)", expected: 0) {
                Benchmark.consume(Double.math.sinh(Self.double))
                Benchmark.consume(Float.math.sinh(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor cosh by hand`() {
            Self.record("Numeric.Math.Accessor.cosh(_:)", expected: 0) {
                Benchmark.consume(Double.math.cosh(Self.double))
                Benchmark.consume(Float.math.cosh(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor tanh by hand`() {
            Self.record("Numeric.Math.Accessor.tanh(_:)", expected: 0) {
                Benchmark.consume(Double.math.tanh(Self.double))
                Benchmark.consume(Float.math.tanh(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor asinh by hand`() {
            Self.record("Numeric.Math.Accessor.asinh(_:)", expected: 0) {
                Benchmark.consume(Double.math.asinh(Self.double))
                Benchmark.consume(Float.math.asinh(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor acosh by hand`() {
            Self.record("Numeric.Math.Accessor.acosh(_:)", expected: 0) {
                Benchmark.consume(Double.math.acosh(Self.double))
                Benchmark.consume(Float.math.acosh(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor atanh by hand`() {
            Self.record("Numeric.Math.Accessor.atanh(_:)", expected: 0) {
                Benchmark.consume(Double.math.atanh(Self.double))
                Benchmark.consume(Float.math.atanh(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor erf by hand`() {
            Self.record("Numeric.Math.Accessor.erf(_:)", expected: 0) {
                Benchmark.consume(Double.math.erf(Self.double))
                Benchmark.consume(Float.math.erf(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor erfc by hand`() {
            Self.record("Numeric.Math.Accessor.erfc(_:)", expected: 0) {
                Benchmark.consume(Double.math.erfc(Self.double))
                Benchmark.consume(Float.math.erfc(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor tgamma by hand`() {
            Self.record("Numeric.Math.Accessor.tgamma(_:)", expected: 0) {
                Benchmark.consume(Double.math.tgamma(Self.double))
                Benchmark.consume(Float.math.tgamma(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor lgamma by hand`() {
            Self.record("Numeric.Math.Accessor.lgamma(_:)", expected: 0) {
                Benchmark.consume(Double.math.lgamma(Self.double))
                Benchmark.consume(Float.math.lgamma(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor logGamma by hand`() {
            Self.record("Numeric.Math.Accessor.logGamma(_:)", expected: 0) {
                Benchmark.consume(Double.math.logGamma(Self.double))
                Benchmark.consume(Float.math.logGamma(Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor pow by hand`() {
            Self.record("Numeric.Math.Accessor.pow(_:_:)", expected: 0) {
                Benchmark.consume(Double.math.pow(Self.double, 2.5))
                Benchmark.consume(Float.math.pow(Self.float, 2.5))
            }
        }

        @Test
        func `Numeric Math Accessor hypot by hand`() {
            Self.record("Numeric.Math.Accessor.hypot(_:_:)", expected: 0) {
                Benchmark.consume(Double.math.hypot(Self.double, 2.5))
                Benchmark.consume(Float.math.hypot(Self.float, 2.5))
            }
        }

        @Test
        func `Numeric Math Accessor atan2 by hand`() {
            Self.record("Numeric.Math.Accessor.atan2(_:_:)", expected: 0) {
                Benchmark.consume(Double.math.atan2(Self.double, 2.5))
                Benchmark.consume(Float.math.atan2(Self.float, 2.5))
            }
        }

        @Test
        func `Numeric Math Accessor root by hand`() {
            Self.record("Numeric.Math.Accessor.root(_:_:)", expected: 0) {
                Benchmark.consume(Double.math.root(Self.double, 3))
                Benchmark.consume(Float.math.root(Self.float, 3))
            }
        }

        @Test
        func `Numeric Math Accessor signGamma by hand`() {
            Self.record("Numeric.Math.Accessor.signGamma(_:)", expected: 0) {
                Benchmark.consume(Double.math.signGamma(-Self.double))
                Benchmark.consume(Float.math.signGamma(-Self.float))
            }
        }

        @Test
        func `Numeric Math Accessor smoothstep by hand`() {
            Self.record("Numeric.Math.Accessor.smoothstep(_:)", expected: 0) {
                Benchmark.consume(Double.math.smoothstep(Self.double))
            }
        }

        @Test
        func `Numeric Math Accessor smoothstep between bounds by hand`() {
            Self.record("Numeric.Math.Accessor.smoothstep(_:from:to:)", expected: 0) {
                Benchmark.consume(Double.math.smoothstep(Self.double, from: 0.25, to: 0.75))
            }
        }
    }
#endif
