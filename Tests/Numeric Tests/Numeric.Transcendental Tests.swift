import Numeric
import Testing

@Suite
struct `Numeric.Transcendental Tests` {

    private func close<Scalar: BinaryFloatingPoint>(_ actual: Scalar, _ expected: Scalar) -> Bool {
        (actual - expected).magnitude <= 16 * Scalar.ulpOfOne * Swift.max(expected.magnitude, 1)
    }

    private func check<Scalar: BinaryFloatingPoint & Numeric.Transcendental>(
        _: Scalar.Type,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        for x in [-2, -0.75, 0, 0.25, 1, 2.5] as [Scalar] {
            #expect(close(Scalar._erf(x) + Scalar._erfc(x), 1), sourceLocation: sourceLocation)
        }
        #expect(Scalar._erf(0) == 0 && Scalar._erfc(0) == 1, sourceLocation: sourceLocation)
        for x in [-2.5, -0.5, 0.5, 1.5, 3.25] as [Scalar] {
            #expect(close(Scalar._tgamma(x + 1), x * Scalar._tgamma(x)), sourceLocation: sourceLocation)
        }
        var factorial: Scalar = 1
        for n in 1...6 {
            #expect(close(Scalar._tgamma(Scalar(n)), factorial), sourceLocation: sourceLocation)
            factorial *= Scalar(n)
        }
        let rootPi: Scalar = 1.7724538509055160272981674833
        #expect(close(Scalar._tgamma(0.5), rootPi), sourceLocation: sourceLocation)
        for x in [-2.5, -1.5, -0.5, 0.5, 4] as [Scalar] {
            let gamma = Scalar._tgamma(x)
            #expect(close(Scalar._lgamma(x), Scalar._log(gamma.magnitude)), sourceLocation: sourceLocation)
            #expect(Scalar._sign(gamma: x) == gamma.sign, sourceLocation: sourceLocation)
        }
    }

    @Test
    func `generic code calls the error and gamma functions of Float and Double`() {
        check(Float.self)
        check(Double.self)
    }

    #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
        @Test
        func `generic code calls the error and gamma functions of Float16`() {
            check(Float16.self)
        }
    #endif

    #if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
        @Test
        func `generic code calls the error and gamma functions of Float80`() {
            check(Float80.self)
        }
    #endif
}
