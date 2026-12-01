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
        steps: Int = 24,
        rounds: Int = 30,
        _ value: (Scalar) -> Scalar
    ) -> Scalar? {
        var low = start
        var step = 1
        while step <= steps {
            let high = end * Scalar(step) / Scalar(steps)
            if high > low, value(high) < 0 {
                var a = low
                var b = high
                var round = 0
                while round < rounds {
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
