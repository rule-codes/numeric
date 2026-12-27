extension Numeric.Math.Accessor where T: FloatingPoint {

    @inlinable
    public func smoothstep(_ share: T) -> T {
        guard !share.isNaN else { return share }
        let s = Swift.min(Swift.max(share, 0), 1)
        let three: T = 3
        return s * s * (three - (s + s))
    }

    @inlinable
    public func smoothstep(_ x: T, from lower: T, to upper: T) -> T {
        guard upper != lower else { return x.isNaN ? x : (x < lower ? 0 : 1) }
        return smoothstep((x - lower) / (upper - lower))
    }
}
