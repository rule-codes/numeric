import Numeric
import Testing

@Suite
struct `Numeric.Ternary Tests` {

    @Test(arguments: Numeric.Ternary.allCases)
    func `negating a ternary negates its value`(ternary: Numeric.Ternary) {
        #expect(Numeric.Ternary.negated(ternary).rawValue == -ternary.rawValue)
        #expect(ternary.negated.rawValue == -ternary.rawValue)
        #expect((-ternary).rawValue == -ternary.rawValue)
    }

    @Test(arguments: Numeric.Ternary.allCases, Numeric.Ternary.allCases)
    func `multiplying ternaries multiplies their values`(lhs: Numeric.Ternary, rhs: Numeric.Ternary) {
        #expect(Numeric.Ternary.multiplying(lhs, rhs).rawValue == lhs.rawValue * rhs.rawValue)
        #expect(lhs.multiplying(rhs).rawValue == lhs.rawValue * rhs.rawValue)
    }
}
