#if Direction
    public import Axis
    public import Direction

    extension Axis where N == 4 {

        public typealias Temporal = Direction::Temporal
    }
#endif
