import Numeric
import Testing

@Suite
struct `Numeric.Sign Tests` {

    @Test(arguments: [(3, Numeric.Sign.positive), (-3, .negative), (0, .zero)])
    func `the sign of a value`(value: Int, sign: Numeric.Sign) {
        #expect(Numeric.Sign(value) == sign)
    }

    @Test(arguments: Numeric.Sign.allCases)
    func `negating a sign agrees with negating a value`(sign: Numeric.Sign) {
        let value = Int(Numeric.Ternary(sign))
        #expect(Numeric.Sign.negated(sign) == Numeric.Sign(-value))
        #expect(sign.negated == Numeric.Sign(-value))
        #expect(-sign == Numeric.Sign(-value))
    }

    @Test(arguments: Numeric.Sign.allCases, Numeric.Sign.allCases)
    func `multiplying signs agrees with multiplying values`(lhs: Numeric.Sign, rhs: Numeric.Sign) {
        let product = Numeric.Sign(Int(Numeric.Ternary(lhs)) * Int(Numeric.Ternary(rhs)))
        #expect(Numeric.Sign.multiplying(lhs, rhs) == product)
        #expect(lhs.multiplying(rhs) == product)
    }
}
