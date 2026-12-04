import Cardinal
import Numeric
import Testing

@Suite struct `Numeric.Crossing Tests` {
    @Test func `the first fall below zero is found to within the last halving`() throws {
        let place = try #require(Numeric.Crossing.first(after: 0.0, through: 1.0) { 0.3 - $0 })
        #expect(place > 0.3 && place - 0.3 < 1e-9)
        #expect(Numeric.Crossing.first(after: 0.0, through: 1.0) { 1 + $0 } == nil)
    }

    @Test func `the counts are cardinals`() throws {
        let steps: Cardinal = 8
        let rounds = Cardinal(UInt(40))
        let place = try #require(
            Numeric.Crossing.first(after: 0.0, through: 1.0, steps: steps, rounds: rounds) { 0.3 - $0 }
        )
        let literal = try #require(Numeric.Crossing.first(after: 0.0, through: 1.0, steps: 8, rounds: 40) { 0.3 - $0 })
        #expect(place == literal)
        #expect(place > 0.3 && place - 0.3 < 1e-9)
    }

    @Test func `one count may be given alone`() throws {
        let place = try #require(Numeric.Crossing.first(after: 0.0, through: 1.0, rounds: 40) { 0.3 - $0 })
        #expect(place > 0.3 && place - 0.3 < 1e-9)
    }

    @Test func `no steps find nothing and no rounds give the end of the step`() {
        #expect(Numeric.Crossing.first(after: 0.0, through: 1.0, steps: 0) { 0.3 - $0 } == nil)
        #expect(Numeric.Crossing.first(after: 0.0, through: 1.0, steps: 4, rounds: 0) { 0.3 - $0 } == 0.5)
    }

    @available(*, deprecated)
    @Test func `the Int forwarder clamps a negative count to zero`() {
        let steps = 4
        let rounds = -1
        #expect(Numeric.Crossing.first(after: 0.0, through: 1.0, steps: steps, rounds: rounds) { 0.3 - $0 } == 0.5)
    }
}
