#if Complex
    import Complex
    import Numeric
    import Testing

    extension `Relaxed Tests` {
        @Suite struct `Complex numbers use relaxed scalar arithmetic` {}
    }

    extension `Relaxed Tests`.`Complex numbers use relaxed scalar arithmetic` {

        @Test
        func `double operations use relaxed scalar arithmetic`() {
            let a = Complex.Number<Double>(2, 3)
            let b = Complex.Number<Double>(4, -5)
            let c = Complex.Number<Double>(1, 1)

            let sum = Numeric.Relaxed.sum(a, b)
            #expect(sum.real.value == 6)
            #expect(sum.imaginary.value == -2)

            let product = Numeric.Relaxed.product(a, b)
            #expect(product.real.value == 23)
            #expect(product.imaginary.value == 2)

            let multiplyAdd = Numeric.Relaxed.multiply(a, b, add: c)
            #expect(multiplyAdd.real.value == 24)
            #expect(multiplyAdd.imaginary.value == 3)

            let rightScaled = Numeric.Relaxed.product(a, Double(2))
            #expect(rightScaled.real.value == 4)
            #expect(rightScaled.imaginary.value == 6)

            let leftScaled = Numeric.Relaxed.product(Double(2), a)
            #expect(leftScaled.real.value == 4)
            #expect(leftScaled.imaginary.value == 6)
        }

        @Test
        func `float operations use relaxed scalar arithmetic`() {
            let a = Complex.Number<Float>(1.5, -2)
            let b = Complex.Number<Float>(-3, 4)
            let c = Complex.Number<Float>(0.5, -1)

            let sum = Numeric.Relaxed.sum(a, b)
            #expect(sum.real.value == -1.5)
            #expect(sum.imaginary.value == 2)

            let product = Numeric.Relaxed.product(a, b)
            #expect(product.real.value == 3.5)
            #expect(product.imaginary.value == 12)

            let multiplyAdd = Numeric.Relaxed.multiply(a, b, add: c)
            #expect(multiplyAdd.real.value == 4)
            #expect(multiplyAdd.imaginary.value == 11)

            let rightScaled = Numeric.Relaxed.product(a, Float(-2))
            #expect(rightScaled.real.value == -3)
            #expect(rightScaled.imaginary.value == 4)

            let leftScaled = Numeric.Relaxed.product(Float(-2), a)
            #expect(leftScaled.real.value == -3)
            #expect(leftScaled.imaginary.value == 4)
        }
    }

#endif
