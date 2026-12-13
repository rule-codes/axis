#if (os(macOS) || os(Linux)) && !DEBUG
    import Axis
    import Benchmark
    import Finite
    import Ordinal
    import Testing

    extension Allocations {
        static let first = Axis<3>.primary
        static let second = Axis<3>.secondary

        @Test
        func `Axis less by hand`() {
            Self.record("Axis.<(_:_:)", expected: 0) { Benchmark.consume(Self.first < Self.second) }
        }

        @Test
        func `Axis less or equal by hand`() {
            Self.record("Axis.<=(_:_:)", expected: 0) { Benchmark.consume(Self.first <= Self.second) }
        }

        @Test
        func `Axis equal by hand`() {
            Self.record("Axis.==(_:_:)", expected: 0) { Benchmark.consume(Self.first == Self.second) }
        }

        @Test
        func `Axis greater by hand`() {
            Self.record("Axis.>(_:_:)", expected: 0) { Benchmark.consume(Self.first > Self.second) }
        }

        @Test
        func `Axis greater or equal by hand`() {
            Self.record("Axis.>=(_:_:)", expected: 0) { Benchmark.consume(Self.first >= Self.second) }
        }

        @Test
        func `Axis bound by hand`() {
            Self.record("Axis.bound", expected: 0) { Benchmark.consume(Axis<3>.bound) }
        }

        @Test
        func `Axis hash by hand`() {
            Self.record("Axis.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.second.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Axis init by hand`() {
            Self.record("Axis.init(_:)", expected: 0) { do { Benchmark.consume(try Axis<3>(Ordinal(2))) } catch { Benchmark.consume(0) } }
        }

        @Test
        func `Axis init ordinal by hand`() {
            Self.record("Axis.init(ordinal:)", expected: 0) { Benchmark.consume(Axis<3>(ordinal: Ordinal(1))) }
        }

        @Test
        func `Axis count by hand`() {
            Self.record("Axis::Axis.count", expected: 0) { Benchmark.consume(Axis<3>.count) }
        }

        @Test
        func `Axis init unchecked by hand`() {
            Self.record("Axis::Axis.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Axis<3>(_unchecked: (), ordinal: Ordinal(2)))
            }
        }

        @Test
        func `Axis ordinal by hand`() {
            Self.record("Axis::Axis.ordinal", expected: 0) { Benchmark.consume(Self.second.ordinal) }
        }

        @Test
        func `Finite Bound contains by hand`() {
            Self.record("Finite.Bound.contains(_:)", expected: 0) {
                Benchmark.consume(Axis<3>.bound.contains(Self.second))
            }
        }
    }
#endif
