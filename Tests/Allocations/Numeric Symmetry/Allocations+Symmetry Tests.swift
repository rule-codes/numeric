#if (os(macOS) || os(Linux)) && !DEBUG
    import Angle
    import Benchmark
    import Numeric_Symmetry
    import Scale
    import Symmetry
    import Tagged
    import Testing

    extension Allocations {
        static let radians: Angle.Radian.Value<Double> = Tagged(_unchecked: 0.75)
        static let degrees: Angle.Degree.Value<Double> = Tagged(_unchecked: 30)
        static let rotation = Symmetry.Rotation<2, Double>(angle: Self.radians)

        @Test
        func `Symmetry Rotation init angle by hand`() {
            Self.record("Symmetry.Rotation.init(angle:)", expected: 0) {
                Benchmark.consume(Symmetry.Rotation<2, Double>(angle: Self.radians))
            }
        }

        @Test
        func `Symmetry Rotation init degrees by hand`() {
            Self.record("Symmetry.Rotation.init(degrees:)", expected: 0) {
                Benchmark.consume(Symmetry.Rotation<2, Double>(degrees: Self.degrees))
            }
        }

        @Test
        func `Symmetry Rotation init phase by hand`() {
            Self.record("Symmetry.Rotation.init(phase:)", expected: 0) {
                Benchmark.consume(Symmetry.Rotation<2, Double>(phase: .quarter))
            }
        }

        @Test
        func `Symmetry Rotation rotated by hand`() {
            Self.record("Symmetry.Rotation.rotated(by:)", expected: 0) {
                Benchmark.consume(Self.rotation.rotated(by: Self.radians))
                Benchmark.consume(Self.rotation.rotated(by: Self.degrees))
            }
        }

        @Test
        func `Symmetry Rotation angle by hand`() {
            Self.record("Symmetry.Rotation.angle", expected: 0) {
                Benchmark.consume(Self.rotation.angle)
            }
        }

        @Test
        func `Symmetry Shear horizontal by hand`() {
            Self.record("Symmetry.Shear.horizontal(_:)", expected: 0) {
                Benchmark.consume(Symmetry.Shear<2, Double>.horizontal(Scale(0.5)))
            }
        }

        @Test
        func `Symmetry Shear vertical by hand`() {
            Self.record("Symmetry.Shear.vertical(_:)", expected: 0) {
                Benchmark.consume(Symmetry.Shear<2, Double>.vertical(Scale(0.5)))
            }
        }
    }
#endif
