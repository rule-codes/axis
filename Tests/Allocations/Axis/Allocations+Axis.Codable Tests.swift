#if (os(macOS) || os(Linux)) && !DEBUG
    import Axis
    import Benchmark
    import Foundation
    import Testing

    extension Allocations {
        static let encodedAxis = Data("1".utf8)

        @Test
        func `Axis encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Axis.encode(to:)", expected: 4) {
                do { Benchmark.consume(try encoder.encode(Axis<3>.secondary)) } catch { Benchmark.consume(0) }
            }
        }

        @Test
        func `Axis decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Axis.init(from:)", expected: 6) {
                do { Benchmark.consume(try decoder.decode(Axis<3>.self, from: Self.encodedAxis)) } catch { Benchmark.consume(0) }
            }
        }
    }
#endif
