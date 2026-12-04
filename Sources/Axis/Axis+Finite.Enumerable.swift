public import Cardinal
public import Finite
public import Ordinal

extension Axis::Axis: Finite::Finite.Enumerable {

    @inlinable
    public static var count: Cardinal::Cardinal { Cardinal::Cardinal(UInt(N)) }

    @inlinable
    public var ordinal: Ordinal::Ordinal { Ordinal::Ordinal(UInt(underlying)) }

    @inlinable
    public init(_unchecked: Void, ordinal: Ordinal::Ordinal) {
        self.underlying = Int(truncatingIfNeeded: ordinal.rawValue)
    }

    @available(*, deprecated, message: "rewrite: Axis.init(_unchecked: (), ordinal: Ordinal(UInt(bitPattern: $1)))")
    @inlinable
    public init(_unchecked: Void, _ underlying: Int) {
        self.init(_unchecked: (), ordinal: Ordinal::Ordinal(UInt(bitPattern: underlying)))
    }
}
