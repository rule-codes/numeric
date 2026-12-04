import Numeric
import Testing

@Suite struct `Numeric.Crossing Tests` {
    @Test func `the first fall below zero is found to within the last halving`() throws {
        let place = try #require(Numeric.Crossing.first(after: 0.0, through: 1.0) { 0.3 - $0 })
        #expect(place > 0.3 && place - 0.3 < 1e-9)
        #expect(Numeric.Crossing.first(after: 0.0, through: 1.0) { 1 + $0 } == nil)
    }

    @Test func `the counts may be of any integer type`() throws {
        let place = try #require(
            Numeric.Crossing.first(after: 0.0, through: 1.0, steps: UInt8(8), rounds: UInt8(40)) { 0.3 - $0 }
        )
        let wide = try #require(Numeric.Crossing.first(after: 0.0, through: 1.0, steps: 8, rounds: 40) { 0.3 - $0 })
        #expect(place == wide)
        #expect(place > 0.3 && place - 0.3 < 1e-9)
    }
}
