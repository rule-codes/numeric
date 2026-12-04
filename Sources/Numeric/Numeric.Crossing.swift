public import Cardinal

extension Numeric {
    /// Where a function first falls below zero along an interval, searched the same way on the CPU and on a GPU.
    public enum Crossing {}
}

extension Numeric.Crossing {
    /// The first place after `start` and up to `end` where `value` is below zero, or nil: the interval is walked in
    /// `steps` even steps, and in the first step whose end is below zero the place is narrowed by `rounds` halvings
    /// to the end of the last half still below zero. A step that ends at or before `start` is passed over.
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
