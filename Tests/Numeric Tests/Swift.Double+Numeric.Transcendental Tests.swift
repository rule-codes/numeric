import Numeric
import Testing

@Suite
struct `Swift.Double+Numeric.Transcendental Tests` {

    @Test
    func `each function of the accessor has its value`() {
        func expect(_ actual: Double, _ expected: Double) {
            #expect((actual - expected).magnitude <= expected.magnitude * 0x1p-48)
        }
        let math = Double.math
        expect(math.sin(0.5), 0.479425538604203)
        expect(math.cos(0.5), 0.8775825618903728)
        expect(math.tan(0.5), 0.5463024898437905)
        expect(math.asin(0.5), 0.5235987755982989)
        expect(math.acos(0.5), 1.0471975511965979)
        expect(math.atan(0.5), 0.4636476090008061)
        expect(math.sinh(0.5), 0.5210953054937474)
        expect(math.cosh(0.5), 1.1276259652063807)
        expect(math.tanh(0.5), 0.46211715726000974)
        expect(math.asinh(0.5), 0.48121182505960347)
        expect(math.atanh(0.5), 0.5493061443340549)
        expect(math.exp(0.5), 1.6487212707001282)
        expect(math.expm1(0.5), 0.6487212707001282)
        expect(math.exp2(0.5), 1.4142135623730951)
        expect(math.exp10(0.5), 3.1622776601683795)
        expect(math.log(0.5), -0.6931471805599453)
        expect(math.log1p(0.5), 0.4054651081081644)
        expect(math.log2(0.5), -1.0)
        expect(math.log10(0.5), -0.3010299956639812)
        expect(math.sqrt(0.5), 0.7071067811865476)
        expect(math.cbrt(0.5), 0.7937005259840998)
        expect(math.acosh(1.5), 0.9624236501192069)
        expect(math.atan2(1, -2), 2.677945044588987)
        expect(math.pow(2, 0.5), 1.4142135623730951)
        expect(math.hypot(3, 4), 5)
        expect(math.erf(0.5), 0.5204998778130465)
        expect(math.erfc(0.5), 0.4795001221869535)
        expect(math.tgamma(0.5), 1.772453850905516)
        expect(math.lgamma(0.5), 0.5723649429247001)
    }

    @Test
    func `each generic function has its value`() {
        func expect(_ actual: Double, _ expected: Double) {
            #expect((actual - expected).magnitude <= expected.magnitude * 0x1p-48)
        }
        expect(Double._sin(0.5), 0.479425538604203)
        expect(Double._cos(0.5), 0.8775825618903728)
        expect(Double._tan(0.5), 0.5463024898437905)
        expect(Double._asin(0.5), 0.5235987755982989)
        expect(Double._acos(0.5), 1.0471975511965979)
        expect(Double._atan(0.5), 0.4636476090008061)
        expect(Double._sinh(0.5), 0.5210953054937474)
        expect(Double._cosh(0.5), 1.1276259652063807)
        expect(Double._tanh(0.5), 0.46211715726000974)
        expect(Double._asinh(0.5), 0.48121182505960347)
        expect(Double._atanh(0.5), 0.5493061443340549)
        expect(Double._exp(0.5), 1.6487212707001282)
        expect(Double._expm1(0.5), 0.6487212707001282)
        expect(Double._exp2(0.5), 1.4142135623730951)
        expect(Double._log(0.5), -0.6931471805599453)
        expect(Double._log1p(0.5), 0.4054651081081644)
        expect(Double._log2(0.5), -1.0)
        expect(Double._log10(0.5), -0.3010299956639812)
        expect(Double._sqrt(0.5), 0.7071067811865476)
        expect(Double._cbrt(0.5), 0.7937005259840998)
        expect(Double._acosh(1.5), 0.9624236501192069)
        expect(Double._atan2(1, -2), 2.677945044588987)
        expect(Double._pow(2, 0.5), 1.4142135623730951)
        expect(Double._hypot(3, 4), 5)
    }
}
