extension Swift.Int {

    @inlinable
    public init(_ ternary: Numeric.Ternary) {
        self = ternary.rawValue
    }
}
