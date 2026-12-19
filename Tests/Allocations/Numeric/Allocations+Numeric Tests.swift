#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Complex
    import Numeric
    import Ordinal
    import Testing

    extension Allocations {
        static let lanes = SIMD4<Double>(1, -0.0, .nan, 4)
        static let complexDouble = Complex.Number<Double>(1.5, -2.5)
        static let complexFloat = Complex.Number<Float>(1.5, -2.5)

        @Test
        func `Numeric identical by hand`() {
            Self.record("Numeric.identical(_:_:)", expected: 0) {
                Benchmark.consume(Numeric.identical(Self.lanes, Self.lanes))
                Benchmark.consume(Numeric.identical(0.0, -0.0))
            }
        }

        @Test
        func `Numeric Integer Saturating add by hand`() {
            Self.record("Numeric.Integer.Saturating.add(_:)", expected: 0) {
                Benchmark.consume(Int8(100).saturating.add(100))
            }
        }

        @Test
        func `Numeric Integer Saturating subtract by hand`() {
            Self.record("Numeric.Integer.Saturating.subtract(_:)", expected: 0) {
                Benchmark.consume(Int8(-100).saturating.subtract(100))
            }
        }

        @Test
        func `Numeric Integer Saturating multiply by hand`() {
            Self.record("Numeric.Integer.Saturating.multiply(by:)", expected: 0) {
                Benchmark.consume(Int8(100).saturating.multiply(by: 3))
            }
        }

        @Test
        func `Numeric Integer Saturating negate by hand`() {
            Self.record("Numeric.Integer.Saturating.negate()", expected: 0) {
                Benchmark.consume(Int8.min.saturating.negate())
            }
        }

        @Test
        func `Numeric Relaxed sum by hand`() {
            Self.record("Numeric.Relaxed.sum(_:_:)", expected: 0) {
                Benchmark.consume(Numeric.Relaxed.sum(Self.complexDouble, Self.complexDouble))
                Benchmark.consume(Numeric.Relaxed.sum(Self.complexFloat, Self.complexFloat))
                Benchmark.consume(Numeric.Relaxed.sum(1.5, 2.5))
            }
        }

        @Test
        func `Numeric Relaxed product by hand`() {
            Self.record("Numeric.Relaxed.product(_:_:)", expected: 0) {
                Benchmark.consume(Numeric.Relaxed.product(Self.complexDouble, Self.complexDouble))
                Benchmark.consume(Numeric.Relaxed.product(Self.complexDouble, 2.0))
                Benchmark.consume(Numeric.Relaxed.product(2.0, Self.complexDouble))
                Benchmark.consume(Numeric.Relaxed.product(Self.complexFloat, Self.complexFloat))
                Benchmark.consume(Numeric.Relaxed.product(Self.complexFloat, Float(2)))
                Benchmark.consume(Numeric.Relaxed.product(Float(2), Self.complexFloat))
            }
        }

        @Test
        func `Numeric Relaxed multiply add by hand`() {
            Self.record("Numeric.Relaxed.multiply(_:_:add:)", expected: 0) {
                Benchmark.consume(
                    Numeric.Relaxed.multiply(Self.complexDouble, Self.complexDouble, add: Self.complexDouble)
                )
                Benchmark.consume(
                    Numeric.Relaxed.multiply(Self.complexFloat, Self.complexFloat, add: Self.complexFloat)
                )
                Benchmark.consume(Numeric.Relaxed.multiply(1.5, 2.5, add: 3.5))
            }
        }

        @Test
        func `Numeric Sign enumeration by hand`() {
            Self.record("Numeric.Sign.count", expected: 0) {
                Benchmark.consume(Numeric.Sign.count as Cardinal)
            }
            Self.record("Numeric.Sign.ordinal", expected: 0) {
                Benchmark.consume(Numeric.Sign.negative.ordinal as Ordinal)
            }
            Self.record("Numeric.Sign.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Numeric.Sign(_unchecked: (), ordinal: 1))
            }
        }

        @Test
        func `Numeric Ternary enumeration by hand`() {
            Self.record("Numeric.Ternary.count", expected: 0) {
                Benchmark.consume(Numeric.Ternary.count as Cardinal)
            }
            Self.record("Numeric.Ternary.ordinal", expected: 0) {
                Benchmark.consume(Numeric.Ternary.positive.ordinal as Ordinal)
            }
            Self.record("Numeric.Ternary.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Numeric.Ternary(_unchecked: (), ordinal: 2))
            }
        }
    }
#endif
