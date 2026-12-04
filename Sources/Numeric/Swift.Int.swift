extension Swift.Int {

    /// The integer a ternary stands for: −1, 0 or 1.
    @inlinable
    public init(_ ternary: Numeric.Ternary) {
        self = ternary.rawValue
    }
}
