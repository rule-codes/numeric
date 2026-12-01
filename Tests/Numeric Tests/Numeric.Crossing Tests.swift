import Numeric
import Testing

@Suite struct `Numeric.Crossing Tests` {
    @Test func `the first fall below zero is found to within the last halving`() throws {
        let place = try #require(Numeric.Crossing.first(after: 0.0, through: 1.0) { 0.3 - $0 })
        #expect(place > 0.3 && place - 0.3 < 1e-9)
        #expect(Numeric.Crossing.first(after: 0.0, through: 1.0) { 1 + $0 } == nil)
    }
}
