#if canImport(Glibc) || canImport(Darwin)
    #if canImport(Glibc)
        @unsafe @preconcurrency import Glibc
    #else
        @unsafe @preconcurrency import Darwin
    #endif
    import Numeric
    import Testing

    @Suite
    struct `Numeric.Math.Accessor where T == Double Tests` {
        @Test
        func `lgamma leaves the C library's global sign alone`() {
            signgam = 7
            #expect(Double.math.lgamma(-0.5).isFinite)
            #expect(Float.math.lgamma(-0.5).isFinite)
            #expect(signgam == 7)
        }

        @Test
        func `exp10 gives each power of ten that Double holds exactly`() {
            #expect(Double.math.exp10(0) == 1)
            #expect(Double.math.exp10(3) == 1000)
            #expect(Double.math.exp10(22) == 1e22)
            #expect(Double.math.exp10(-.infinity) == 0)
        }
    }
#endif
