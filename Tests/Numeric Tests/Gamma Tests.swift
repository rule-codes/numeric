import Testing

@testable import Numeric

@Suite
struct `Gamma Tests` {

    @Test
    func `sign Gamma Double NaN returns plus without trapping`() {
        #expect(Double.math.sign(gamma: .nan) == .plus)
    }

    @Test
    func `sign Gamma Double negative infinity returns plus without trapping`() {
        #expect(Double.math.sign(gamma: -.infinity) == .plus)
    }

    @Test
    func `sign Gamma Double positive infinity returns plus`() {
        #expect(Double.math.sign(gamma: .infinity) == .plus)
    }

    @Test
    func `sign Gamma Double negative zero returns plus`() {
        #expect(Double.math.sign(gamma: -0.0) == .plus)
    }

    @Test
    func `sign Gamma Double magnitude beyond Int range returns plus without trapping`() {

        #expect(Double.math.sign(gamma: -1e300) == .plus)
        #expect(Double.math.sign(gamma: -9.3e18) == .plus)
    }

    @Test
    func `sign Gamma Double non integer parity preserved`() {
        #expect(Double.math.sign(gamma: -0.5) == .minus)
        #expect(Double.math.sign(gamma: -1.5) == .plus)
        #expect(Double.math.sign(gamma: -2.5) == .minus)
        #expect(Double.math.sign(gamma: -3.5) == .plus)
    }

    @Test
    func `sign Gamma Float NaN returns plus without trapping`() {
        #expect(Float.math.sign(gamma: .nan) == .plus)
    }

    @Test
    func `sign Gamma Float negative infinity returns plus without trapping`() {
        #expect(Float.math.sign(gamma: -.infinity) == .plus)
    }

    @Test
    func `sign Gamma Float negative zero returns plus`() {
        #expect(Float.math.sign(gamma: -0.0) == .plus)
    }

    @Test
    func `sign Gamma Float magnitude beyond Int range returns plus without trapping`() {

        #expect(Float.math.sign(gamma: -1e30) == .plus)
        #expect(Float.math.sign(gamma: -9.3e18) == .plus)
    }

    @Test
    func `sign Gamma Float non integer parity preserved`() {
        #expect(Float.math.sign(gamma: -0.5) == .minus)
        #expect(Float.math.sign(gamma: -1.5) == .plus)
        #expect(Float.math.sign(gamma: -2.5) == .minus)
    }
}
