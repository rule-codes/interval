#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Interval
    import Testing

    extension Allocations {
        static let discrete: Interval.Discrete<Ordinal> = {
            do throws(Interval.Discrete<Ordinal>.Error) {
                return try Interval.Discrete<Ordinal>(start: Ordinal(5), count: Cardinal(3))
            } catch {
                preconditionFailure("5 plus 3 does not overflow")
            }
        }()
        static let otherDiscrete: Interval.Discrete<Ordinal> = {
            do throws(Interval.Discrete<Ordinal>.Error) {
                return try Interval.Discrete<Ordinal>(start: Ordinal(2), end: Ordinal(9))
            } catch {
                preconditionFailure("2 is not after 9")
            }
        }()

        @Test
        func `Interval Discrete init start count by hand`() {
            Self.record("Interval.Discrete.init(start:count:)", expected: 0) {
                do { Benchmark.consume(try Interval.Discrete<Ordinal>(start: Ordinal(5), count: Cardinal(3))) } catch { Benchmark.consume(0) }
            }
        }

        @Test
        func `Interval Discrete init start end by hand`() {
            Self.record("Interval.Discrete.init(start:end:)", expected: 0) {
                do { Benchmark.consume(try Interval.Discrete<Ordinal>(start: Ordinal(2), end: Ordinal(9))) } catch { Benchmark.consume(0) }
            }
        }

        @Test
        func `Interval Discrete init range by hand`() {
            Self.record("Interval.Discrete.init(_:)", expected: 0) {
                do { Benchmark.consume(try Interval.Discrete<Ordinal>(Ordinal(2)..<Ordinal(9))) } catch { Benchmark.consume(0) }
            }
        }

        @Test
        func `Interval Discrete range by hand`() {
            Self.record("Interval.Discrete.range", expected: 0) { Benchmark.consume(Self.discrete.range) }
        }

        @Test
        func `Range init discrete by hand`() {
            Self.record("Swift::Range.init(_:)", expected: 0) { Benchmark.consume(Range(Self.discrete)) }
        }

        @Test
        func `Interval Discrete equality by hand`() {
            Self.record("Interval.Discrete.==(_:_:)", expected: 0) {
                Benchmark.consume(Self.discrete == Self.otherDiscrete)
            }
        }

        @Test
        func `Interval Discrete contains by hand`() {
            Self.record("Interval.Discrete.contains(_:)", expected: 0) {
                Benchmark.consume(Self.discrete.contains(Ordinal(6)))
            }
        }

        @Test
        func `Interval Discrete count by hand`() {
            Self.record("Interval.Discrete.count", expected: 0) { Benchmark.consume(Self.discrete.count) }
        }

        @Test
        func `Interval Discrete hash by hand`() {
            Self.record("Interval.Discrete.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.discrete.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Interval Discrete isEmpty by hand`() {
            Self.record("Interval.Discrete.isEmpty", expected: 0) { Benchmark.consume(Self.discrete.isEmpty) }
        }

        @Test
        func `Interval Discrete translated by hand`() {
            Self.record("Interval.Discrete.translated(by:)", expected: 0) {
                do { Benchmark.consume(try Self.discrete.translated(by: Difference(-2))) } catch { Benchmark.consume(0) }
            }
        }
    }
#endif
