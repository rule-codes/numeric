#if Symmetry
    import Algebra
    import Angle
    import Numeric
    import Symmetry
    import Symmetry_Dimension
    import Tagged
    import Testing

    @Suite
    struct `Rotation Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}

        @Test
        func `Identity is correctly initialized`() {
            let identity = Rotation<2, Double>.identity
            #expect(identity.matrix[0][0] == 1)
            #expect(identity.matrix[1][1] == 1)
            #expect(identity.matrix[0][1] == 0)
            #expect(identity.matrix[1][0] == 0)
        }

        @Test
        func `Initialize from angle`() {
            let rotation = Rotation<2, Double>(angle: .pi.quarter)
            let angle = Double.pi / 4.0

            #expect(abs(rotation.matrix[0][0] - Double.math.cos(angle)) < 1e-10)
            #expect(abs(rotation.matrix[1][1] - Double.math.cos(angle)) < 1e-10)
            #expect(abs(rotation.matrix[1][0] - Double.math.sin(angle)) < 1e-10)
            #expect(abs(rotation.matrix[0][1] + Double.math.sin(angle)) < 1e-10)
        }

        @Test
        func `Initialize from degrees`() {
            let rotation = Rotation<2, Double>(degrees: Degree(90))

            #expect(abs(rotation.matrix[0][0]) < 1e-10)
            #expect(abs(rotation.matrix[1][1]) < 1e-10)
            #expect(abs(rotation.matrix[1][0] - 1) < 1e-10)
            #expect(abs(rotation.matrix[0][1] + 1) < 1e-10)
        }

        @Test
        func `Initialize from cos and sin`() {
            let rotation = Rotation<2, Double>(cos: 0.6, sin: 0.8)
            #expect(rotation.matrix[0][0] == 0.6)
            #expect(rotation.matrix[1][1] == 0.6)
            #expect(rotation.matrix[1][0] == 0.8)
            #expect(rotation.matrix[0][1] == -0.8)
        }

        @Test
        func `Angle property returns correct value`() {
            let rotation = Rotation<2, Double>(angle: .pi.third)
            let bool = abs(rotation.angle.underlying - Double.pi / 3) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Angle property can be set`() {
            var rotation = Rotation<2, Double>(angle: .pi.quarter)
            rotation.angle = .pi.half
            let bool = abs(rotation.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Static concatenate composes rotations`() {
            let rotation1 = Rotation<2, Double>(angle: .pi.quarter)
            let rotation2 = Rotation<2, Double>(angle: .pi.quarter)
            let result = rotation1.concatenating(rotation2)

            let bool = abs(result.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Static concatenate with identity returns original`() {
            let rotation = Rotation<2, Double>(angle: .pi.third)
            let identity = Rotation<2, Double>.identity
            let result = rotation.concatenating(identity)

            #expect(abs(result.angle.underlying - rotation.angle.underlying) < 1e-10)
        }

        @Test
        func `Concatenating instance method works`() {
            let rotation1 = Rotation<2, Double>(angle: .pi.sixth)
            let rotation2 = Rotation<2, Double>(angle: .pi.third)
            let result = rotation1.concatenating(rotation2)

            let bool = abs(result.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Static inverted returns inverse rotation`() {
            let rotation = Rotation<2, Double>(angle: .pi.quarter)
            let inverted = rotation.inverted

            #expect(abs(inverted.angle.underlying + rotation.angle.underlying) < 1e-10)
        }

        @Test
        func `Static inverted of identity is identity`() {
            let identity = Rotation<2, Double>.identity
            let inverted = identity.inverted

            #expect(inverted.matrix[0][0] == 1)
            #expect(inverted.matrix[1][1] == 1)
            #expect(inverted.matrix[0][1] == 0)
            #expect(inverted.matrix[1][0] == 0)
        }

        @Test
        func `Inverted instance property works`() {
            let rotation = Rotation<2, Double>(angle: .pi.third)
            let inverted = rotation.inverted

            #expect(abs(inverted.angle.underlying + rotation.angle.underlying) < 1e-10)
        }

        @Test
        func `Composition with inverse yields identity`() {
            let rotation = Rotation<2, Double>(angle: Radian(_unchecked: Double.pi / 5))
            let inverted = rotation.inverted
            let result = rotation.concatenating(inverted)

            #expect(abs(result.matrix[0][0] - 1) < 1e-10)
            #expect(abs(result.matrix[1][1] - 1) < 1e-10)
            #expect(abs(result.matrix[0][1]) < 1e-10)
            #expect(abs(result.matrix[1][0]) < 1e-10)
        }

        @Test
        func `Quarter turn is 90 degrees`() {
            let quarterTurn = Rotation<2, Double>.quarterTurn
            let bool = abs(quarterTurn.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Half turn is 180 degrees`() {
            let halfTurn = Rotation<2, Double>.halfTurn
            #expect(abs(abs(halfTurn.angle.underlying) - Double.pi) < 1e-10)
        }

        @Test
        func `Quarter turn clockwise is -90 degrees`() {
            let quarterTurnCW = Rotation<2, Double>.quarterTurnClockwise
            let bool = abs(quarterTurnCW.angle.underlying + Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Rotated by angle works`() {
            let rotation = Rotation<2, Double>(angle: Radian<Double>.pi.sixth)
            let rotated = rotation.rotated(by: Radian<Double>.pi.third)

            let bool = abs(rotated.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Rotated by degrees works`() {
            let rotation = Rotation<2, Double>(angle: .pi.quarter)
            let rotated = rotation.rotated(by: Degree(45))

            let bool = abs(rotated.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Equal rotations are equal`() {
            let rotation1 = Rotation<2, Double>(angle: .pi.quarter)
            let rotation2 = Rotation<2, Double>(angle: .pi.quarter)

            #expect(rotation1 == rotation2)
        }

        @Test
        func `Different rotations are not equal`() {
            let rotation1 = Rotation<2, Double>(angle: .pi.quarter)
            let rotation2 = Rotation<2, Double>(angle: .pi.third)

            #expect(rotation1 != rotation2)
        }

    }
#endif
