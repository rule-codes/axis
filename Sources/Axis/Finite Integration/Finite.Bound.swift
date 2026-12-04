public import Finite

extension Finite.Bound {
    @inlinable
    public func contains(_ axis: Axis<N>) -> Bool {
        axis.underlying >= 0 && axis.underlying < N
    }
}
