extension Numeric.Math {
    struct Nearest {
        let value: Double
        let integer: Int

        init(_ x: Double) {
            let shifted = x + Self.shift
            value = shifted - Self.shift
            integer = Int(truncatingIfNeeded: shifted.bitPattern &- Self.shift.bitPattern)
        }
    }
}

extension Numeric.Math.Nearest {

    static let shift = 0x1.8p52
}
