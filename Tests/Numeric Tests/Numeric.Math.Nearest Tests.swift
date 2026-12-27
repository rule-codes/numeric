import Testing

@testable import Numeric

@Suite
struct `Numeric.Math.Nearest Tests` {

    @Test(arguments: [0, 1, 0.5, 1.5, 2.5, 0.49999999999999994, 1_109_999.5, 1_110_000.5, 0x1p50 + 0.5, 0x1p51 - 1, 0x1p51 - 0.75])
    func `the nearest whole number is the one that rounding to nearest or even gives`(x: Double) {
        for x in [x, -x] {
            let nearest = Numeric.Math.Nearest(x)
            #expect(nearest.value == x.rounded(.toNearestOrEven))
            #expect(nearest.integer == Int(x.rounded(.toNearestOrEven)))
        }
    }

    @Test(arguments: [Double.infinity, -.infinity, .nan, .greatestFiniteMagnitude])
    func `a value with no nearest Int does not stop the program`(x: Double) {
        #expect(!(Numeric.Math.Nearest(x).value.magnitude < 0x1p52))
    }
}
