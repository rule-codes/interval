#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Interval
    import Testing

    extension Allocations {
        @Test
        func `Interval Relation init by hand`() {
            Self.record("Interval.Relation.init(_:_:)", expected: 0) {
                Benchmark.consume(Interval.Relation(2..<5, 3..<9))
            }
        }

        @Test
        func `Interval Discrete relation by hand`() {
            Self.record("Interval.Discrete.relation(to:)", expected: 0) {
                Benchmark.consume(Self.discrete.relation(to: Self.otherDiscrete))
            }
        }

        @Test
        func `Interval Discrete intersection by hand`() {
            Self.record("Interval.Discrete.intersection(_:)", expected: 0) {
                Benchmark.consume(Self.discrete.intersection(Self.otherDiscrete))
            }
        }

        @Test
        func `Interval Discrete gap by hand`() {
            Self.record("Interval.Discrete.gap(to:)", expected: 0) {
                Benchmark.consume(Self.discrete.gap(to: Self.otherDiscrete))
            }
        }
    }
#endif
