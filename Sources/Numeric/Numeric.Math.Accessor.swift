extension Numeric.Math {

    public struct Accessor<T>: Sendable {
        @usableFromInline
        package init() {}
    }
}

extension Numeric.Math.Accessor: Swift.Equatable where T: Swift.Equatable {}
extension Numeric.Math.Accessor: Swift.Hashable where T: Swift.Hashable {}
