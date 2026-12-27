import Axis
import Foundation
import Ordinal
import Testing

enum `Axis validation Tests` {}

extension `Axis validation Tests` {
    @Suite struct `Axis validation preserves the dimension` {
        @Test(arguments: [UInt(0), 1, UInt(Int.max), UInt.max])
        func `Zero dimensions have no valid axis`(index: UInt) {
            #expect(throws: Axis<0>.Error.outOfBounds(Int(clamping: index))) {
                try Axis<0>(Ordinal(index))
            }
            #expect(Axis<0>.count == 0)
            #expect(Array(Axis<0>.allCases).isEmpty)
        }

        private typealias Negative = Axis<-1>

        @Test(arguments: [UInt(0), 1, UInt(Int.max), UInt.max])
        func `A negative dimension has no axis`(index: UInt) {
            #expect(throws: Negative.Error.outOfBounds(Int(clamping: index))) {
                try Negative(Ordinal(index))
            }
            #expect(Negative(ordinal: Ordinal(index)) == nil)
            #expect(Negative.count == 0)
            #expect(Array(Negative.allCases).isEmpty)
        }

        @Test(arguments: [UInt(0), 1, 2, UInt(Int.max), UInt(Int.max) + 1, UInt.max - 1, UInt.max])
        func `An unchecked axis gives back the ordinal it was made from`(index: UInt) {
            #expect(Axis<3>(_unchecked: (), ordinal: Ordinal(index)).ordinal == Ordinal(index))
        }

        @Test(arguments: [UInt(2), UInt(Int.max), UInt(Int.max) + 1, UInt(Int.max) + 2, UInt.max])
        func `No perpendicular turns an unchecked index into an axis of the plane`(index: UInt) {
            let axis = Axis<2>(_unchecked: (), ordinal: Ordinal(index))
            #expect(!Axis<2>.bound.contains(axis.perpendicular))
            #expect(axis.perpendicular.perpendicular == axis)
        }

        @Test(arguments: [Int.min, -1, 3, Int.max])
        func `Decoding rejects an index outside the dimension`(index: Int) throws {
            let data = try JSONEncoder().encode(index)
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Axis<3>.self, from: data)
            }
        }

        @Test(arguments: [UInt(0), 1, 2])
        func `Decoding preserves a valid axis`(index: UInt) throws {
            let axis = try Axis<3>(Ordinal(index))
            let data = try JSONEncoder().encode(axis)
            #expect(try JSONDecoder().decode(Axis<3>.self, from: data) == axis)
        }

        @Test func `Construction takes an ordinal or an integer literal`() throws {
            let position: Ordinal = 2
            #expect(try Axis<3>(position) == .tertiary)
            #expect(try Axis<3>(0) == .primary)
            #expect(try Axis<3>(.zero) == .primary)
            #expect(throws: Axis<3>.Error.outOfBounds(3)) {
                try Axis<3>(3)
            }
            #expect(throws: Axis<3>.Error.outOfBounds(Int.max)) {
                try Axis<3>(Ordinal(UInt.max))
            }
        }

        @Test func `Errors belong to the axis dimension`() {
            let two: any Swift::Error = Axis<2>.Error.outOfBounds(3)
            let three: any Swift::Error = Axis<3>.Error.outOfBounds(3)
            #expect(two is Axis<2>.Error)
            #expect(!(two is Axis<3>.Error))
            #expect(three is Axis<3>.Error)
            #expect(Set([Axis<2>.Error.outOfBounds(3), .outOfBounds(3)]).count == 1)
        }
    }
}
