#if Symmetry
    public import Algebra
    public import Angle
    public import Numeric
    public import Symmetry
    public import Tagged

    extension Symmetry.Rotation where N == 2, Scalar: BinaryFloatingPoint & Numeric.Transcendental & Sendable {

        public var angle: Angle.Radian.Value<Scalar> {
            get { Angle.Radian.Value(_unchecked: Scalar._atan2(matrix[1][0], matrix[0][0])) }
            set { self = Self(angle: newValue) }
        }

        @inlinable
        public init(angle: Angle.Radian.Value<Scalar>) {
            let c = angle.cos.value
            let s = angle.sin.value
            var m = InlineArray<2, InlineArray<2, Scalar>>(
                repeating: InlineArray<2, Scalar>(repeating: .zero)
            )
            m[0][0] = c
            m[0][1] = -s
            m[1][0] = s
            m[1][1] = c
            self.init(matrix: m)
        }

        @inlinable
        public init(degrees: Angle.Degree.Value<Scalar>) {
            self.init(angle: degrees.radians)
        }

        @inlinable
        public func rotated(by angle: Angle.Radian.Value<Scalar>) -> Self {
            concatenating(Self(angle: angle))
        }

        @inlinable
        public func rotated(by degrees: Angle.Degree.Value<Scalar>) -> Self {
            rotated(by: degrees.radians)
        }

        /// The rotation by a whole number of quarter turns, counterclockwise, with exact entries 0, 1 and −1.
        @inlinable
        public init(phase: Symmetry.Phase) {
            switch phase {
            case .zero: self.init(cos: 1, sin: 0)
            case .quarter: self.init(cos: 0, sin: 1)
            case .half: self.init(cos: -1, sin: 0)
            case .threeQuarter: self.init(cos: 0, sin: -1)
            }
        }

        @available(*, deprecated, message: "rewrite: init(phase: .quarter)")
        @inlinable
        public static var quarterTurn: Self { Self(phase: .quarter) }

        @available(*, deprecated, message: "rewrite: init(phase: .half)")
        @inlinable
        public static var halfTurn: Self { Self(phase: .half) }

        @available(*, deprecated, message: "rewrite: init(phase: .threeQuarter)")
        @inlinable
        public static var quarterTurnClockwise: Self { Self(phase: .threeQuarter) }
    }
#endif
