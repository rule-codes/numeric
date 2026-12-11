import Numeric
import Testing

enum `Traits Tests` {}

extension `Traits Tests` {
    @Suite
    struct `Traits do not change what a dependent sees` {
        static func weight<Scalar: BinaryFloatingPoint>(_ x: Scalar, _ derivative: Scalar) -> [Scalar] {
            var weights = [Scalar](repeating: 0, count: 1)
            let weight = 2 / ((1 - x * x) * derivative * derivative)
            weights[0] = weight
            return weights
        }

        @Test
        func `a literal divided by a generic scalar stays that scalar`() {
            #expect(Self.weight(0.5, 2.0) == [2 / 3.0])
        }
    }
}
