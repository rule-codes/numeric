#if Symmetry
    import Scale
    import Symmetry
    import Numeric_Symmetry
    import Testing

    enum `Shear+Scale Tests` {}

    extension `Shear+Scale Tests` {
        @Suite
        struct `Shear Scale Tests` {

            @Test
            func `Horizontal shear only affects x`() {
                let shear = Symmetry.Shear<2, Double>.horizontal(Scale<1, Double>(0.5))
                #expect(shear.x == 0.5)
                #expect(shear.y == 0)
            }

            @Test
            func `Vertical shear only affects y`() {
                let shear = Symmetry.Shear<2, Double>.vertical(Scale<1, Double>(0.3))
                #expect(shear.x == 0)
                #expect(shear.y == 0.3)
            }
        }
    }
#endif
