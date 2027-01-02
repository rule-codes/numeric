public import Numeric

extension Numeric {
    public enum Laws {}
}

extension Numeric.Laws {
    @inlinable
    static func near<T: FloatingPoint>(_ value: T, _ expected: T) -> Bool {
        (value - expected).magnitude <= 16 * T.ulpOfOne * Swift.max(expected.magnitude, 1)
    }

    @inlinable
    public static func roots<T: Numeric.Transcendental & FloatingPoint>(_: T.Type) -> Bool {
        T._sqrt(9) == 3
            && T._sqrt(-1).isNaN
            && T._sqrt(-T.zero).sign == .minus
            && near(T._cbrt(27), 3)
            && near(T._cbrt(-8), -2)
            && near(T._hypot(3, -4), 5)
            && T._hypot(.infinity, .nan) == .infinity
    }

    @inlinable
    public static func erf<T: Numeric.Transcendental & FloatingPoint>(_: T.Type) -> Bool {
        T._erf(0) == 0
            && T._erfc(0) == 1
            && T._erf(.infinity) == 1
            && T._erf(-.infinity) == -1
            && T._erfc(.infinity) == 0
            && T._erfc(-.infinity) == 2
            && T._erf(-1) == -T._erf(1)
            && near(T._erf(1) + T._erfc(1), 1)
    }

    @inlinable
    public static func gamma<T: Numeric.Transcendental & FloatingPoint>(_: T.Type) -> Bool {
        near(T._tgamma(1), 1)
            && near(T._tgamma(5), 24)
            && near(T._lgamma(1), 0)
            && near(T._lgamma(2), 0)
            && T._sign(gamma: 4) == .plus
            && T._sign(gamma: -1 / 2) == .minus
    }

    @inlinable
    public static func powers<T: Numeric.Transcendental & FloatingPoint>(_: T.Type) -> Bool {
        T._pow(2, 3) == 8
            && T._pow(-2, 2) == 4
            && T._pow(.nan, 0) == 1
            && T._pow(1, .nan) == 1
            && T._atan2(0, 1) == 0
    }

    @inlinable
    public static func nan<T: Numeric.Transcendental & FloatingPoint>(_: T.Type) -> Bool {
        T._sqrt(.nan).isNaN
            && T._cbrt(.nan).isNaN
            && T._erf(.nan).isNaN
            && T._erfc(.nan).isNaN
            && T._tgamma(.nan).isNaN
            && T._lgamma(.nan).isNaN
            && T._atan2(.nan, 1).isNaN
    }
}
