public import Cardinal

extension Numeric {
    public enum Crossing {}
}

extension Numeric.Crossing {
    @inlinable
    @inline(__always)
    public static func first<Scalar: BinaryFloatingPoint>(
        after start: Scalar,
        through end: Scalar,
        steps: Cardinal = 24,
        rounds: Cardinal = 30,
        _ value: (Scalar) -> Scalar
    ) -> Scalar? {
        let stepCount = Int(clamping: steps)
        let roundCount = Int(clamping: rounds)
        var low = start
        var step = 1
        while step <= stepCount {
            let high = end * Scalar(step) / Scalar(stepCount)
            if high > low, value(high) < 0 {
                var a = low
                var b = high
                var round = 0
                while round < roundCount {
                    let middle = (a + b) / 2
                    if value(middle) < 0 { b = middle } else { a = middle }
                    round &+= 1
                }
                return b
            }
            low = Swift.max(low, high)
            step &+= 1
        }
        return nil
    }
}
