#if Direction
    public import Axis
    public import Direction

    extension Axis where N == 2 {

        public typealias Vertical = Direction::Vertical
    }
#endif
