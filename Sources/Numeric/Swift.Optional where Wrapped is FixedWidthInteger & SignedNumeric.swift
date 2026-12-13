extension Swift::Optional where Wrapped: FixedWidthInteger & SignedNumeric {

    @inlinable
    public static prefix func -? (value: Self) -> Self {
        guard let v = value else { return nil }
        let (result, overflow) = (0 as Wrapped).subtractingReportingOverflow(v)
        return overflow ? nil : result
    }
}
