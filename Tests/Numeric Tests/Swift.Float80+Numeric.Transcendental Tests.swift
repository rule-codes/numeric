#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    import Numeric
    import Testing

    @Suite
    struct `Swift.Float80+Numeric.Transcendental Tests` {

        private func expect(_ actual: Float80, _ expected: Float80, sourceLocation: SourceLocation = #_sourceLocation) {
            #expect((actual - expected).magnitude <= 4 * expected.ulp, sourceLocation: sourceLocation)
            #expect((Float80(Double(expected)) - expected).magnitude > 4 * expected.ulp, sourceLocation: sourceLocation)
        }

        @Test
        func `each function of the accessor has its value at the precision of Float80`() {
            let math = Float80.math
            expect(math.sin(0.5), 0.479425538604203000273287935216)
            expect(math.cos(0.5), 0.877582561890372716116281582604)
            expect(math.tan(0.5), 0.546302489843790513255179465780)
            expect(math.asin(0.5), 0.523598775598298873077107230547)
            expect(math.acos(0.5), 1.047197551196597746154214461093)
            expect(math.atan(0.5), 0.463647609000806116214256231461)
            expect(math.sinh(0.5), 0.521095305493747361622425626411)
            expect(math.cosh(0.5), 1.127625965206380785226225161403)
            expect(math.tanh(0.5), 0.462117157260009758502318483644)
            expect(math.asinh(0.5), 0.481211825059603447497758913424)
            expect(math.atanh(0.5), 0.549306144334054845697622618461)
            expect(math.acosh(1.5), 0.962423650119206894995517826849)
            expect(math.exp(0.5), 1.648721270700128146848650787814)
            expect(math.expm1(0.5), 0.648721270700128146848650787814)
            expect(math.exp2(0.5), 1.414213562373095048801688724210)
            expect(math.exp10(0.5), 3.162277660168379331998893544433)
            expect(math.log(0.5), -0.693147180559945309417232121458)
            expect(math.log1p(0.5), 0.405465108108164381978013115464)
            expect(math.log10(0.5), -0.301029995663981195213738894724)
            expect(math.sqrt(0.5), 0.707106781186547524400844362105)
            expect(math.cbrt(0.5), 0.793700525984099737375852819636)
            expect(math.atan2(1, -2), 2.677945044588987122248387151818)
            expect(math.pow(2, 0.5), 1.414213562373095048801688724210)
            expect(math.root(2, 3), 1.259921049894873164767210607278)
            expect(math.root(2, 5), 1.148698354997035006798626946777)
            expect(math.root(-2, 5), -1.148698354997035006798626946777)
            #expect((1...200).allSatisfy { math.root(Float80($0), 3) == math.cbrt(Float80($0)) })
            #expect(math.root(-4, 2).isNaN)
            #expect(math.root(0, 2) == 0)
            expect(math.erf(0.5), 0.520499877813046537682746653892)
            expect(math.erfc(0.5), 0.479500122186953462317253346108)
            expect(math.tgamma(0.5), 1.772453850905516027298167483341)
            expect(math.lgamma(0.5), 0.572364942924700087071713676757)
            #expect(math.log2(0.5) == -1)
            #expect(math.hypot(3, 4) == 5)
        }

        @Test
        func `each generic function has its value at the precision of Float80`() {
            expect(Float80._sin(0.5), 0.479425538604203000273287935216)
            expect(Float80._cos(0.5), 0.877582561890372716116281582604)
            expect(Float80._tan(0.5), 0.546302489843790513255179465780)
            expect(Float80._asin(0.5), 0.523598775598298873077107230547)
            expect(Float80._acos(0.5), 1.047197551196597746154214461093)
            expect(Float80._atan(0.5), 0.463647609000806116214256231461)
            expect(Float80._sinh(0.5), 0.521095305493747361622425626411)
            expect(Float80._cosh(0.5), 1.127625965206380785226225161403)
            expect(Float80._tanh(0.5), 0.462117157260009758502318483644)
            expect(Float80._asinh(0.5), 0.481211825059603447497758913424)
            expect(Float80._atanh(0.5), 0.549306144334054845697622618461)
            expect(Float80._acosh(1.5), 0.962423650119206894995517826849)
            expect(Float80._exp(0.5), 1.648721270700128146848650787814)
            expect(Float80._expm1(0.5), 0.648721270700128146848650787814)
            expect(Float80._exp2(0.5), 1.414213562373095048801688724210)
            expect(Float80._log(0.5), -0.693147180559945309417232121458)
            expect(Float80._log1p(0.5), 0.405465108108164381978013115464)
            expect(Float80._log10(0.5), -0.301029995663981195213738894724)
            expect(Float80._sqrt(0.5), 0.707106781186547524400844362105)
            expect(Float80._cbrt(0.5), 0.793700525984099737375852819636)
            expect(Float80._atan2(1, -2), 2.677945044588987122248387151818)
            expect(Float80._pow(2, 0.5), 1.414213562373095048801688724210)
            #expect(Float80._log2(0.5) == -1)
            #expect(Float80._hypot(3, 4) == 5)
        }

        @Test
        func `The sign of the gamma function follows the laws of Float and Double`() {
            let math = Float80.math
            #expect(math.sign(gamma: .nan) == .plus)
            #expect(math.sign(gamma: -.infinity) == .plus)
            #expect(math.sign(gamma: .infinity) == .plus)
            #expect(math.sign(gamma: -0.0) == .plus)
            #expect(math.sign(gamma: -Float80.greatestFiniteMagnitude) == .plus)
            #expect(math.sign(gamma: -0.5) == .minus)
            #expect(math.sign(gamma: -1.5) == .plus)
            #expect(math.sign(gamma: -2.5) == .minus)
            #expect(math.sign(gamma: -3.5) == .plus)
        }

        @Test
        func `Float80 witnesses keep the elementary atom contracts`() {
            `Numeric Elementary Contract Tests`.check(Float80.self)
        }
    }
#endif
