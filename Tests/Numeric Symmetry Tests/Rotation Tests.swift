#if Symmetry
    import Algebra
    import Angle
    import Numeric
    import Symmetry
    import Numeric_Symmetry
    import Tagged
    import Testing

    @Suite
    struct `Rotation Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}

        @Test
        func `Identity is correctly initialized`() {
            let identity = Symmetry.Rotation<2, Double>.identity
            #expect(identity.matrix[0][0] == 1)
            #expect(identity.matrix[1][1] == 1)
            #expect(identity.matrix[0][1] == 0)
            #expect(identity.matrix[1][0] == 0)
        }

        @Test
        func `Initialize from angle`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let angle = Double.pi / 4.0

            #expect(abs(rotation.matrix[0][0] - Double.math.cos(angle)) < 1e-10)
            #expect(abs(rotation.matrix[1][1] - Double.math.cos(angle)) < 1e-10)
            #expect(abs(rotation.matrix[1][0] - Double.math.sin(angle)) < 1e-10)
            #expect(abs(rotation.matrix[0][1] + Double.math.sin(angle)) < 1e-10)
        }

        @Test
        func `Initialize from degrees`() {
            let rotation = Symmetry.Rotation<2, Double>(degrees: Angle.Degree.Value(90))

            #expect(abs(rotation.matrix[0][0]) < 1e-10)
            #expect(abs(rotation.matrix[1][1]) < 1e-10)
            #expect(abs(rotation.matrix[1][0] - 1) < 1e-10)
            #expect(abs(rotation.matrix[0][1] + 1) < 1e-10)
        }

        @Test
        func `Initialize from cos and sin`() {
            let rotation = Symmetry.Rotation<2, Double>(cos: 0.6, sin: 0.8)
            #expect(rotation.matrix[0][0] == 0.6)
            #expect(rotation.matrix[1][1] == 0.6)
            #expect(rotation.matrix[1][0] == 0.8)
            #expect(rotation.matrix[0][1] == -0.8)
        }

        @Test
        func `Angle property returns correct value`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: .pi.third)
            let bool = abs(rotation.angle.underlying - Double.pi / 3) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Angle property can be set`() {
            var rotation = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            rotation.angle = .pi.half
            let bool = abs(rotation.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Static concatenate composes rotations`() {
            let rotation1 = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let rotation2 = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let result = rotation1.concatenating(rotation2)

            let bool = abs(result.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Static concatenate with identity returns original`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: .pi.third)
            let identity = Symmetry.Rotation<2, Double>.identity
            let result = rotation.concatenating(identity)

            #expect(abs(result.angle.underlying - rotation.angle.underlying) < 1e-10)
        }

        @Test
        func `Concatenating instance method works`() {
            let rotation1 = Symmetry.Rotation<2, Double>(angle: .pi.sixth)
            let rotation2 = Symmetry.Rotation<2, Double>(angle: .pi.third)
            let result = rotation1.concatenating(rotation2)

            let bool = abs(result.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Static inverted returns inverse rotation`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let inverted = rotation.inverted

            #expect(abs(inverted.angle.underlying + rotation.angle.underlying) < 1e-10)
        }

        @Test
        func `Static inverted of identity is identity`() {
            let identity = Symmetry.Rotation<2, Double>.identity
            let inverted = identity.inverted

            #expect(inverted.matrix[0][0] == 1)
            #expect(inverted.matrix[1][1] == 1)
            #expect(inverted.matrix[0][1] == 0)
            #expect(inverted.matrix[1][0] == 0)
        }

        @Test
        func `Inverted instance property works`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: .pi.third)
            let inverted = rotation.inverted

            #expect(abs(inverted.angle.underlying + rotation.angle.underlying) < 1e-10)
        }

        @Test
        func `Composition with inverse yields identity`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: Angle.Radian.Value(_unchecked: Double.pi / 5))
            let inverted = rotation.inverted
            let result = rotation.concatenating(inverted)

            #expect(abs(result.matrix[0][0] - 1) < 1e-10)
            #expect(abs(result.matrix[1][1] - 1) < 1e-10)
            #expect(abs(result.matrix[0][1]) < 1e-10)
            #expect(abs(result.matrix[1][0]) < 1e-10)
        }

        @Test
        func `Quarter turn is 90 degrees`() {
            let quarter = Symmetry.Rotation<2, Double>(phase: .quarter)
            #expect(quarter.angle.underlying == Double.pi / 2)
        }

        @Test
        func `Half turn is 180 degrees`() {
            let half = Symmetry.Rotation<2, Double>(phase: .half)
            #expect(half.angle.underlying == Double.pi)
        }

        @Test
        func `Three quarter turn is -90 degrees`() {
            let threeQuarter = Symmetry.Rotation<2, Double>(phase: .threeQuarter)
            #expect(threeQuarter.angle.underlying == -Double.pi / 2)
        }

        @Test
        func `Phase zero is the identity`() {
            #expect(Symmetry.Rotation<2, Double>(phase: .zero) == .identity)
        }

        @Test
        func `Phase matches the rotation by its angle`() {
            for phase in Symmetry.Phase.allCases {
                let byPhase = Symmetry.Rotation<2, Double>(phase: phase)
                let byDegrees = Symmetry.Rotation<2, Double>(degrees: Angle.Degree.Value(Double(phase.degrees)))
                for (row, column) in [(0, 0), (0, 1), (1, 0), (1, 1)] {
                    #expect(abs(byPhase.matrix[row][column] - byDegrees.matrix[row][column]) < 1e-12)
                }
            }
        }

        @Test
        func `Rotated by angle works`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: Angle.Radian.Value<Double>.pi.sixth)
            let rotated = rotation.rotated(by: Angle.Radian.Value<Double>.pi.third)

            let bool = abs(rotated.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Rotated by degrees works`() {
            let rotation = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let rotated = rotation.rotated(by: Angle.Degree.Value(45))

            let bool = abs(rotated.angle.underlying - Double.pi / 2) < 1e-10
            #expect(bool == true)
        }

        @Test
        func `Equal rotations are equal`() {
            let rotation1 = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let rotation2 = Symmetry.Rotation<2, Double>(angle: .pi.quarter)

            #expect(rotation1 == rotation2)
        }

        @Test
        func `Different rotations are not equal`() {
            let rotation1 = Symmetry.Rotation<2, Double>(angle: .pi.quarter)
            let rotation2 = Symmetry.Rotation<2, Double>(angle: .pi.third)

            #expect(rotation1 != rotation2)
        }

    }

    extension `Rotation Tests` {
        @available(*, deprecated)
        @Test
        func `The deprecated quarter turns forward to init(phase:)`() {
            typealias R = Symmetry.Rotation<2, Double>
            #expect(R.quarterTurn == R(phase: .quarter))
            #expect(R.halfTurn == R(phase: .half))
            #expect(R.quarterTurnClockwise == R(phase: .threeQuarter))
        }
    }
#endif
