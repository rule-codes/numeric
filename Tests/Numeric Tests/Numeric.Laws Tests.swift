import Numeric
import Numeric_Test_Support
import Testing

@Suite
struct `Numeric.Laws Tests` {

    private func keeps<T: Numeric.Transcendental & FloatingPoint>(
        _: T.Type,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        #expect(Numeric.Laws.roots(T.self), sourceLocation: sourceLocation)
        #expect(Numeric.Laws.erf(T.self), sourceLocation: sourceLocation)
        #expect(Numeric.Laws.gamma(T.self), sourceLocation: sourceLocation)
        #expect(Numeric.Laws.powers(T.self), sourceLocation: sourceLocation)
        #expect(Numeric.Laws.nan(T.self), sourceLocation: sourceLocation)
    }

    @Test
    func `Float and Double keep the laws`() {
        keeps(Float.self)
        keeps(Double.self)
    }

    #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
        @Test
        func `Float16 keeps the laws`() {
            keeps(Float16.self)
        }
    #endif

    #if !(os(Windows) || os(Android)) && (arch(i386) || arch(x86_64))
        @Test
        func `Float80 keeps the laws`() {
            keeps(Float80.self)
        }
    #endif
}
