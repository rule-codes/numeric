import Testing

@testable import Numeric

@Suite
struct `Numeric.Math.Exponential Tests` {

    @Test(arguments: [(1.25, 2), (1.75, 4)])
    func `a subnormal halfway between two values rounds to the even one`(significand: Double, steps: Int) {
        let scaled = Numeric.Math.Exponential.scaled(Numeric.Math.Pair(significand), by: -1073)
        #expect(scaled == Double(steps) * Double.leastNonzeroMagnitude)
    }

    @Test(arguments: [(1.25, 0x1p-60, 3), (1.25, -0x1p-60, 2), (1.75, 0x1p-60, 4), (1.75, -0x1p-60, 3)])
    func `the low part of a subnormal decides on which side of halfway it lies`(high: Double, low: Double, steps: Int) {
        let scaled = Numeric.Math.Exponential.scaled(Numeric.Math.Pair(high, low), by: -1073)
        #expect(scaled == Double(steps) * Double.leastNonzeroMagnitude)
    }
}
