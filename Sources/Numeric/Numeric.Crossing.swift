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

    @available(
        *,
        deprecated,
        message: "rewrite: first(after: $0, through: $1, steps: Cardinal(UInt(clamping: $2)), rounds: Cardinal(UInt(clamping: $3)), $4)"
    )
    @_disfavoredOverload
    @inlinable
    @inline(__always)
    public static func first<Scalar: BinaryFloatingPoint>(
        after start: Scalar,
        through end: Scalar,
        steps: Int,
        rounds: Int,
        _ value: (Scalar) -> Scalar
    ) -> Scalar? {
        first(
            after: start,
            through: end,
            steps: Cardinal(UInt(clamping: steps)),
            rounds: Cardinal(UInt(clamping: rounds)),
            value
        )
    }
}
