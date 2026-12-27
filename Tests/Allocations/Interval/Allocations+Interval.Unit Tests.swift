#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Interval
    import Testing

    extension Allocations {
        @Test
        func `Interval Unit init float literal by hand`() {
            Self.record("Interval.Unit.init(floatLiteral:)", expected: 0) {
                Benchmark.consume(Interval.Unit<Double>(floatLiteral: 0.25))
            }
        }

        @Test
        func `Interval Unit init integer literal by hand`() {
            Self.record("Interval.Unit.init(integerLiteral:)", expected: 0) {
                Benchmark.consume(Interval.Unit<Double>(integerLiteral: 1))
            }
        }
    }
#endif
