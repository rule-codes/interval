#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Interval
    import Testing

    struct CountedPosition: Ordinal.`Protocol`, Codable {
        typealias Domain = Never
        typealias Count = Cardinal
        typealias Offset = Difference

        let ordinal: Ordinal

        init(_ ordinal: Ordinal) { self.ordinal = ordinal }

        init(from decoder: any Decoder) throws {
            self.init(Ordinal(try decoder.singleValueContainer().decode(UInt.self)))
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(ordinal.rawValue)
        }
    }

    extension Allocations {
        static let encodedDiscrete = Data(#"{"start":5,"end":8}"#.utf8)
        static let encodedUnit = Data("[0.5]".utf8)

        @Test
        func `Interval Discrete encode by hand`() throws {
            let encoder = JSONEncoder()
            let interval = try Interval.Discrete(start: CountedPosition(Ordinal(5)), end: CountedPosition(Ordinal(8)))
            Self.record("Interval.Discrete.encode(to:)", expected: 10) {
                Benchmark.consume(try? encoder.encode(interval))
            }
        }

        @Test
        func `Interval Discrete decode by hand`() throws {
            let decoder = JSONDecoder()
            #expect(try decoder.decode(Interval.Discrete<CountedPosition>.self, from: Self.encodedDiscrete).end.ordinal == Ordinal(8))
            Self.record("Interval.Discrete.init(from:)", expected: 14) {
                Benchmark.consume(try? decoder.decode(Interval.Discrete<CountedPosition>.self, from: Self.encodedDiscrete))
            }
        }

        @Test
        func `Interval Unit encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Interval.Unit.encode(to:)", expected: 9) {
                Benchmark.consume(try? encoder.encode([Interval.Unit<Double>.half]))
            }
        }

        @Test
        func `Interval Unit decode by hand`() throws {
            let decoder = JSONDecoder()
            #expect(try decoder.decode([Interval.Unit<Double>].self, from: Self.encodedUnit).count == 1)
            Self.record("Interval.Unit.init(from:)", expected: 12) {
                Benchmark.consume(try? decoder.decode([Interval.Unit<Double>].self, from: Self.encodedUnit))
            }
        }
    }
#endif
