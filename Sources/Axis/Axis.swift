public import Finite
public import Ordinal

public struct Axis<let N: Int>: Hashable, Comparable, Sendable {

    public let underlying: Int

    @inlinable
    public init(_ ordinal: Ordinal) throws(Self.Error) {
        guard N > 0, ordinal.rawValue < UInt(N) else {
            throw .outOfBounds(Int(clamping: ordinal.rawValue))
        }
        self.underlying = Int(ordinal.rawValue)
    }

    @available(*, deprecated, message: "rewrite: Axis.init(Ordinal(UInt(bitPattern: $0)))")
    @_disfavoredOverload
    @inlinable
    public init(_ underlying: Int) throws(Self.Error) {
        guard underlying >= 0 else { throw .outOfBounds(underlying) }
        try self.init(Ordinal(UInt(underlying)))
    }
}

extension Axis {

    @inlinable
    public static func == (lhs: Axis, rhs: Axis) -> Bool {
        lhs.underlying == rhs.underlying
    }

    @inlinable
    public static func < (lhs: Axis, rhs: Axis) -> Bool {
        lhs.underlying < rhs.underlying
    }

    @inlinable
    public static func <= (lhs: Axis, rhs: Axis) -> Bool {
        lhs.underlying <= rhs.underlying
    }

    @inlinable
    public static func > (lhs: Axis, rhs: Axis) -> Bool {
        lhs.underlying > rhs.underlying
    }

    @inlinable
    public static func >= (lhs: Axis, rhs: Axis) -> Bool {
        lhs.underlying >= rhs.underlying
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(underlying)
    }
}

extension Axis {
    @inlinable
    public static var bound: Finite.Bound<N> { Finite.Bound() }

    @available(*, deprecated, renamed: "bound")
    @inlinable
    public static var finiteBound: Finite.Bound<N> { bound }

    @inlinable
    public init?(ordinal: Ordinal) {
        guard N > 0, ordinal.rawValue < UInt(N) else { return nil }
        self.init(_unchecked: (), ordinal: ordinal)
    }
}

extension Axis where N == 1 {

    @inlinable
    public static var primary: Self { Self(_unchecked: (), ordinal: 0) }
}

extension Axis where N == 2 {

    @inlinable
    public static var primary: Self { Self(_unchecked: (), ordinal: 0) }

    @inlinable
    public static var secondary: Self { Self(_unchecked: (), ordinal: 1) }

    @inlinable
    public static func perpendicular(of axis: Self) -> Self {
        Self(_unchecked: (), ordinal: Ordinal(UInt(1 - axis.underlying)))
    }

    @inlinable
    public var perpendicular: Self {
        Self.perpendicular(of: self)
    }
}

extension Axis where N == 3 {

    @inlinable
    public static var primary: Self { Self(_unchecked: (), ordinal: 0) }

    @inlinable
    public static var secondary: Self { Self(_unchecked: (), ordinal: 1) }

    @inlinable
    public static var tertiary: Self { Self(_unchecked: (), ordinal: 2) }
}

extension Axis where N == 4 {

    @inlinable
    public static var primary: Self { Self(_unchecked: (), ordinal: 0) }

    @inlinable
    public static var secondary: Self { Self(_unchecked: (), ordinal: 1) }

    @inlinable
    public static var tertiary: Self { Self(_unchecked: (), ordinal: 2) }

    @inlinable
    public static var quaternary: Self { Self(_unchecked: (), ordinal: 3) }
}

#if !hasFeature(Embedded)
    extension Axis: Swift::Codable {

        public init(from decoder: any Decoder) throws(any Swift::Error) {
            let container = try decoder.singleValueContainer()
            let value = try container.decode(Int.self)
            do throws(Self.Error) {
                self = try Self(Ordinal(UInt(bitPattern: value)))
            } catch {
                throw DecodingError.dataCorrupted(
                    DecodingError.Context(
                        codingPath: decoder.codingPath,
                        debugDescription:
                            "Axis index \(value) out of bounds for \(N)-dimensional space"
                    )
                )
            }
        }

        public func encode(to encoder: any Encoder) throws(any Swift::Error) {
            var container = encoder.singleValueContainer()
            try container.encode(underlying)
        }
    }
#endif
