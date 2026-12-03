#if Direction
    public import Axis
    public import Direction

    extension Axis where N == 3 {

        public typealias Depth = Direction::Depth
    }
#endif
