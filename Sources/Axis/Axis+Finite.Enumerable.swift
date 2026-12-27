public import Cardinal
public import Finite
public import Ordinal

extension Axis::Axis: Finite::Finite.Enumerable {

    @inlinable
    public static var count: Cardinal::Cardinal { Finite::Finite.Bound<N>.capacity }

    @inlinable
    public var ordinal: Ordinal::Ordinal { Ordinal::Ordinal(UInt(bitPattern: underlying)) }

    @inlinable
    public init(_unchecked: Void, ordinal: Ordinal::Ordinal) {
        self.underlying = Int(truncatingIfNeeded: ordinal.rawValue)
    }
}
