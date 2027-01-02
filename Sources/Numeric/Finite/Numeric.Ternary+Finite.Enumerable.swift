#if Finite
    public import Cardinal
    public import Finite
    import Index
    public import Ordinal
    import Tagged

    extension Numeric.Ternary: Finite.Enumerable {

        @inlinable
        public static var count: Cardinal { Cardinal(3) }

        @inlinable
        public var ordinal: Ordinal {
            switch self {
            case .negative: Ordinal(0)
            case .zero: Ordinal(1)
            case .positive: Ordinal(2)
            }
        }

        @inlinable
        public init(_unchecked: Void, ordinal: Ordinal) {
            precondition(ordinal.rawValue < 3)
            switch ordinal.rawValue {
            case 0: self = .negative
            case 1: self = .zero
            default: self = .positive
            }
        }
    }
#endif
