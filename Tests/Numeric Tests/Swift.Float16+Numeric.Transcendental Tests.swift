#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    import Numeric
    import Testing
    import Tolerance

    @Suite
    struct `Swift.Float16+Numeric.Transcendental Tests` {

        @Test
        func `float16 Basic Operations`() throws {

            let x: Float16 = 2.0
            let y: Float16 = 3.0

            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.sqrt(4.0), 2.0))

            #expect(try Tolerance(absolute: 1e-1).contains(Float16.math.pow(x, y), 8.0))

            let e = Float16.math.exp(1.0)
            #expect(try Tolerance(absolute: 1e-1).contains(e, 2.718))
            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.log(e), 1.0))
        }

        @Test
        func `float16 Trigonometry`() throws {

            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.sin(Float16.pi / 2), 1.0))

            #expect(try Tolerance(absolute: 1e-3).contains(Float16.math.cos(0), 1.0))

            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.tan(Float16.pi / 4), 1.0))
        }

        @Test
        func `float16 Root`() throws {

            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.root(8.0, 3), 2.0))

            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.root(-8.0, 3), -2.0))
        }

        @Test
        func `float16 Hypot`() throws {

            #expect(try Tolerance(absolute: 1e-2).contains(Float16.math.hypot(3.0, 4.0), 5.0))

            #expect(Float16.math.hypot(.infinity, 0).isInfinite)
            #expect(Float16.math.hypot(0, .infinity).isInfinite)
        }

        private func nearest(_ actual: Float16, _ exact: Double) -> Bool {
            let expected = Float16(exact)
            return expected.isNaN ? actual.isNaN : actual.bitPattern == expected.bitPattern
        }

        @Test
        func `each function of the accessor gives the nearest result, that of Double`() {
            let math = Float16.math
            let double = Double.math
            let every = (UInt16.min...UInt16.max).lazy.map { Float16(bitPattern: $0) }
            #expect(every.allSatisfy { nearest(math.sin($0), double.sin(Double($0))) })
            #expect(every.allSatisfy { nearest(math.cos($0), double.cos(Double($0))) })
            #expect(every.allSatisfy { nearest(math.tan($0), double.tan(Double($0))) })
            #expect(every.allSatisfy { nearest(math.asin($0), double.asin(Double($0))) })
            #expect(every.allSatisfy { nearest(math.acos($0), double.acos(Double($0))) })
            #expect(every.allSatisfy { nearest(math.atan($0), double.atan(Double($0))) })
            #expect(every.allSatisfy { nearest(math.sinh($0), double.sinh(Double($0))) })
            #expect(every.allSatisfy { nearest(math.cosh($0), double.cosh(Double($0))) })
            #expect(every.allSatisfy { nearest(math.tanh($0), double.tanh(Double($0))) })
            #expect(every.allSatisfy { nearest(math.asinh($0), double.asinh(Double($0))) })
            #expect(every.allSatisfy { nearest(math.acosh($0), double.acosh(Double($0))) })
            #expect(every.allSatisfy { nearest(math.atanh($0), double.atanh(Double($0))) })
            #expect(every.allSatisfy { nearest(math.exp($0), double.exp(Double($0))) })
            #expect(every.allSatisfy { nearest(math.expm1($0), double.expm1(Double($0))) })
            #expect(every.allSatisfy { nearest(math.exp2($0), double.exp2(Double($0))) })
            #expect(every.allSatisfy { nearest(math.exp10($0), double.exp10(Double($0))) })
            #expect(every.allSatisfy { nearest(math.log($0), double.log(Double($0))) })
            #expect(every.allSatisfy { nearest(math.log1p($0), double.log1p(Double($0))) })
            #expect(every.allSatisfy { nearest(math.log2($0), double.log2(Double($0))) })
            #expect(every.allSatisfy { nearest(math.log10($0), double.log10(Double($0))) })
            #expect(every.allSatisfy { nearest(math.sqrt($0), double.sqrt(Double($0))) })
            #expect(every.allSatisfy { nearest(math.cbrt($0), double.cbrt(Double($0))) })
            #expect(every.allSatisfy { nearest(math.erf($0), double.erf(Double($0))) })
            #expect(every.allSatisfy { nearest(math.erfc($0), double.erfc(Double($0))) })
            #expect(every.allSatisfy { nearest(math.tgamma($0), double.tgamma(Double($0))) })
            #expect(every.allSatisfy { nearest(math.lgamma($0), double.lgamma(Double($0))) })
            for degree in [-3, -2, 2, 3, 4, 5] {
                #expect(every.allSatisfy { nearest(math.root($0, degree), double.root(Double($0), degree)) })
            }
            let some = Swift.stride(from: UInt16.min, to: UInt16.max, by: 251).map { Float16(bitPattern: $0) }
            #expect(some.allSatisfy { a in some.allSatisfy { nearest(math.atan2(a, $0), double.atan2(Double(a), Double($0))) } })
            #expect(some.allSatisfy { a in some.allSatisfy { nearest(math.pow(a, $0), double.pow(Double(a), Double($0))) } })
            #expect(some.allSatisfy { a in some.allSatisfy { nearest(math.hypot(a, $0), double.hypot(Double(a), Double($0))) } })
        }

        @Test
        func `each generic function gives the value of the accessor`() {
            #expect(Float16._sin(0.5) == Float16.math.sin(0.5))
            #expect(Float16._cos(0.5) == Float16.math.cos(0.5))
            #expect(Float16._tan(0.5) == Float16.math.tan(0.5))
            #expect(Float16._asin(0.5) == Float16.math.asin(0.5))
            #expect(Float16._acos(0.5) == Float16.math.acos(0.5))
            #expect(Float16._atan(0.5) == Float16.math.atan(0.5))
            #expect(Float16._sinh(0.5) == Float16.math.sinh(0.5))
            #expect(Float16._cosh(0.5) == Float16.math.cosh(0.5))
            #expect(Float16._tanh(0.5) == Float16.math.tanh(0.5))
            #expect(Float16._asinh(0.5) == Float16.math.asinh(0.5))
            #expect(Float16._atanh(0.5) == Float16.math.atanh(0.5))
            #expect(Float16._exp(0.5) == Float16.math.exp(0.5))
            #expect(Float16._expm1(0.5) == Float16.math.expm1(0.5))
            #expect(Float16._exp2(0.5) == Float16.math.exp2(0.5))
            #expect(Float16._log(0.5) == Float16.math.log(0.5))
            #expect(Float16._log1p(0.5) == Float16.math.log1p(0.5))
            #expect(Float16._log2(0.5) == Float16.math.log2(0.5))
            #expect(Float16._log10(0.5) == Float16.math.log10(0.5))
            #expect(Float16._sqrt(0.5) == Float16.math.sqrt(0.5))
            #expect(Float16._cbrt(0.5) == Float16.math.cbrt(0.5))
            #expect(Float16._acosh(1.5) == Float16.math.acosh(1.5))
            #expect(Float16._atan2(1.5, 0.5) == Float16.math.atan2(1.5, 0.5))
            #expect(Float16._pow(1.5, 0.5) == Float16.math.pow(1.5, 0.5))
            #expect(Float16._hypot(1.5, 0.5) == Float16.math.hypot(1.5, 0.5))
        }

        @Test
        func `The sign of the gamma function follows the laws of Float and Double`() {
            let math = Float16.math
            #expect(math.sign(gamma: .nan) == .plus)
            #expect(math.sign(gamma: -.infinity) == .plus)
            #expect(math.sign(gamma: .infinity) == .plus)
            #expect(math.sign(gamma: -0.0) == .plus)
            #expect(math.sign(gamma: -Float16.greatestFiniteMagnitude) == .plus)
            #expect(math.sign(gamma: -0.5) == .minus)
            #expect(math.sign(gamma: -1.5) == .plus)
            #expect(math.sign(gamma: -2.5) == .minus)
            #expect(math.sign(gamma: -3.5) == .plus)
        }

        @Test
        func `Float16 witnesses keep the elementary atom contracts`() {
            `Numeric Elementary Contract Tests`.check(Float16.self)
        }
    }
#endif
