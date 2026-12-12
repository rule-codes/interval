#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Interval
    import Testing

    extension Allocations {
        @Test
        func `Interval Bound count by hand`() {
            Self.record("Interval.Bound.count", expected: 0) { Benchmark.consume(Interval.Bound.count) }
        }

        @Test
        func `Interval Bound ordinal by hand`() {
            Self.record("Interval.Bound.ordinal", expected: 0) { Benchmark.consume(Interval.Bound.upper.ordinal) }
        }

        @Test
        func `Interval Bound init ordinal by hand`() {
            Self.record("Interval.Bound.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Interval.Bound(_unchecked: (), ordinal: Ordinal(1)))
            }
        }

        @Test
        func `Interval Boundary count by hand`() {
            Self.record("Interval.Boundary.count", expected: 0) { Benchmark.consume(Interval.Boundary.count) }
        }

        @Test
        func `Interval Boundary ordinal by hand`() {
            Self.record("Interval.Boundary.ordinal", expected: 0) {
                Benchmark.consume(Interval.Boundary.open.ordinal)
            }
        }

        @Test
        func `Interval Boundary init ordinal by hand`() {
            Self.record("Interval.Boundary.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Interval.Boundary(_unchecked: (), ordinal: Ordinal(1)))
            }
        }

        @Test
        func `Interval Endpoint count by hand`() {
            Self.record("Interval.Endpoint.count", expected: 0) { Benchmark.consume(Interval.Endpoint.count) }
        }

        @Test
        func `Interval Endpoint ordinal by hand`() {
            Self.record("Interval.Endpoint.ordinal", expected: 0) { Benchmark.consume(Interval.Endpoint.end.ordinal) }
        }

        @Test
        func `Interval Endpoint init ordinal by hand`() {
            Self.record("Interval.Endpoint.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Interval.Endpoint(_unchecked: (), ordinal: Ordinal(1)))
            }
        }
    }
#endif
