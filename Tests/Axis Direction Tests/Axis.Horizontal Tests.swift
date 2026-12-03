#if Direction
    import Axis
    import Axis_Direction
    import Direction
    import Testing

    @Suite
    struct `Axis.Horizontal - Typealias` {

        @Test
        func `Axis2 Horizontal is identical to Horizontal`() {
            #expect(Axis<2>.Horizontal.leftward == Horizontal.leftward)
            #expect(Axis<2>.Horizontal.leftward.opposite == Horizontal.leftward.opposite)
        }

        @Test
        func `All Horizontal functionality available via Axis2 Horizontal`() {
            #expect(Axis<2>.Horizontal.rightward.opposite == Horizontal.rightward.opposite)
            #expect(Axis<2>.Horizontal.rightward.isRightward == Horizontal.rightward.isRightward)
            #expect(Axis<2>.Horizontal.rightward.isLeftward == Horizontal.rightward.isLeftward)
            #expect(Axis<2>.Horizontal.leftward.opposite == Horizontal.leftward.opposite)
            #expect(Axis<2>.Horizontal.leftward.isRightward == Horizontal.leftward.isRightward)
            #expect(Axis<2>.Horizontal.leftward.isLeftward == Horizontal.leftward.isLeftward)
        }

        @Test
        func `Horizontal available for 2D`() {

            _ = Axis<2>.Horizontal.rightward
        }
    }
#endif
