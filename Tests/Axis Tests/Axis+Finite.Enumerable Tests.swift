import Axis
import Axis_Test_Support
import Cardinal
import Finite
import Ordinal
import Testing

enum `Axis+Finite.Enumerable Tests` {}

extension `Axis+Finite.Enumerable Tests` {
    @Suite
    struct `Finite axis enumeration maps each index to one axis` {

        @Test
        func `count equals dimension`() {
            #expect(Axis<1>.count == 1)
            #expect(Axis<2>.count == 2)
            #expect(Axis<3>.count == 3)
            #expect(Axis<4>.count == 4)
        }

        @Test
        func `ordinal matches index`() {
            #expect(Axis<3>.primary.underlying == 0)
            #expect(Axis<3>.primary.ordinal == 0)
            #expect(Axis<3>.secondary.underlying == 1)
            #expect(Axis<3>.secondary.ordinal == 1)
            #expect(Axis<3>.tertiary.underlying == 2)
            #expect(Axis<3>.tertiary.ordinal == 2)
        }

        @Test(arguments: [0, 1, 2])
        func `init from index creates correct axis`(index: Int) {
            let axis: Axis<3>?
            do throws(Axis<3>.Error) {
                axis = try Axis(index)
            } catch {
                axis = nil
            }
            #expect(axis != nil)
            #expect(axis?.underlying == index)
        }

        @Test(arguments: [0, 1, 2, 3])
        func `Axis indices round trip through construction`(index: Int) {
            let axis: Axis<4>?
            do throws(Axis<4>.Error) {
                axis = try Axis(index)
            } catch {
                axis = nil
            }
            #expect(axis != nil)
            #expect(axis?.underlying == index)
            let reconstructed: Axis<4>?
            do throws(Axis<4>.Error) {
                reconstructed = try Axis(axis!.underlying)
            } catch {
                reconstructed = nil
            }
            #expect(reconstructed?.underlying == axis?.underlying)
        }
    }
}

extension `Axis+Finite.Enumerable Tests`.`Finite axis enumeration maps each index to one axis` {
    @Suite struct `No axis enumeration unit cases are defined` {}

    @Suite struct `No axis enumeration boundary cases are defined` {}

    @Suite struct `No axis enumeration integration cases are defined` {}
}

extension `Axis+Finite.Enumerable Tests` {
    @Suite
    struct `Axis case collections contain every dimension index in order` {

        @Test
        func `allCases for 1D has 1 element`() {
            let allCases = Array(Axis<1>.allCases)
            #expect(allCases.count == 1)
            #expect(allCases[0].underlying == 0)
        }

        @Test
        func `allCases for 2D has 2 elements`() {
            let allCases = Array(Axis<2>.allCases)
            #expect(allCases.count == 2)
            #expect(allCases[0] == .primary)
            #expect(allCases[1] == .secondary)
        }

        @Test
        func `allCases for 3D has 3 elements`() {
            let allCases = Array(Axis<3>.allCases)
            #expect(allCases.count == 3)
            #expect(allCases[0] == .primary)
            #expect(allCases[1] == .secondary)
            #expect(allCases[2] == .tertiary)
        }

        @Test
        func `allCases for 4D has 4 elements`() {
            let allCases = Array(Axis<4>.allCases)
            #expect(allCases.count == 4)
            #expect(allCases[0] == .primary)
            #expect(allCases[1] == .secondary)
            #expect(allCases[2] == .tertiary)
            #expect(allCases[3] == .quaternary)
        }

        @Test
        func `allCases are in order by index`() {
            let allCases = Array(Axis<4>.allCases)
            for (index, axis) in allCases.enumerated() {
                #expect(axis.underlying == index)
            }
        }
    }
}

extension `Axis+Finite.Enumerable Tests`.`Axis case collections contain every dimension index in order` {
    @Suite struct `No axis case collection unit cases are defined` {}

    @Suite struct `No axis case collection boundary cases are defined` {}

    @Suite struct `No axis case collection integration cases are defined` {}
}

extension `Axis+Finite.Enumerable Tests` {
    @Suite
    struct `Axis iteration preserves ordered random access traversal` {

        @Test
        func `Axis case iteration visits every index in order`() {
            var indices: [Int] = []
            for axis in Axis<3>.allCases {
                indices.append(axis.underlying)
            }
            #expect(indices == [0, 1, 2])
        }

        @Test
        func `allCases supports RandomAccessCollection operations`() {
            let allCases = Axis<5>.allCases
            #expect(allCases.count == 5)
            let third = allCases.index(allCases.startIndex, offsetBy: 2)
            #expect(allCases[third].underlying == 2)
            #expect(allCases.first?.underlying == 0)
            #expect(allCases.last?.underlying == 4)
        }
    }
}

extension `Axis+Finite.Enumerable Tests`.`Axis iteration preserves ordered random access traversal` {
    @Suite struct `No axis iteration unit cases are defined` {}

    @Suite struct `No axis iteration boundary cases are defined` {}

    @Suite struct `No axis iteration integration cases are defined` {}
}
