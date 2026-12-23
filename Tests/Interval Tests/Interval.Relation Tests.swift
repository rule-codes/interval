import Interval
import Ordinal
import Testing

private let ranges: [Range<Int>] = (0..<10).flatMap { lower in (lower..<10).map { lower..<$0 } }

private let nonempty = ranges.filter { !$0.isEmpty }

private func holds(_ relation: Interval.Relation, _ a: Range<Int>, _ b: Range<Int>) -> Bool {
    let (s, e, t, f) = (a.lowerBound, a.upperBound, b.lowerBound, b.upperBound)
    return switch relation {
    case .before: e < t
    case .meets: e == t
    case .overlaps: s < t && t < e && e < f
    case .starts: s == t && e < f
    case .during: t < s && e < f
    case .finishes: t < s && e == f
    case .equal: s == t && e == f
    case .finishedBy: s < t && e == f
    case .contains: s < t && f < e
    case .startedBy: s == t && f < e
    case .overlappedBy: t < s && s < f && f < e
    case .metBy: f == s
    case .after: f < s
    }
}

private func discrete(_ range: Range<Int>) throws -> Interval.Discrete<Ordinal> {
    try Interval.Discrete(start: Ordinal(UInt(range.lowerBound)), end: Ordinal(UInt(range.upperBound)))
}

@Suite
struct `Interval.Relation Tests` {

    @Test
    func `exactly one relation holds and it is the one classified`() {
        for a in nonempty {
            for b in nonempty {
                let held = Interval.Relation.allCases.filter { holds($0, a, b) }

                #expect(held.count == 1)
                #expect(a.relation(to: b) == held.first)
            }
        }
    }

    @Test
    func `swapping the intervals inverts the relation`() {
        #expect(Interval.Relation.allCases.count == 13)
        for a in nonempty {
            for b in nonempty {
                #expect(b.relation(to: a) == a.relation(to: b)?.inverse)
            }
        }
    }

    @Test
    func `composition equals what enumeration finds`() {
        var found: [Interval.Relation: [Interval.Relation: Set<Interval.Relation>]] = [:]
        for a in nonempty {
            for b in nonempty {
                guard let first = a.relation(to: b) else { continue }
                for c in nonempty {
                    guard let next = b.relation(to: c), let whole = a.relation(to: c) else {
                        continue
                    }
                    found[first, default: [:]][next, default: []].insert(whole)
                }
            }
        }

        for first in Interval.Relation.allCases {
            for next in Interval.Relation.allCases {
                #expect(first.composed(with: next) == found[first]?[next])
            }
        }
    }

    @Test
    func `an empty interval has no relation intersection or gap`() throws {
        for empty in ranges where empty.isEmpty {
            for other in ranges {
                #expect(empty.relation(to: other) == nil)
                #expect(other.relation(to: empty) == nil)
                #expect(empty.intersection(other) == nil)
                #expect(other.intersection(empty) == nil)
                #expect(empty.gap(to: other) == nil)
                #expect(other.gap(to: empty) == nil)

                let interval = try discrete(empty)
                let against = try discrete(other)
                #expect(interval.relation(to: against) == nil)
                #expect(interval.intersection(against) == nil)
                #expect(against.gap(to: interval) == nil)
            }
        }
    }

    @Test
    func `intersection and gap cover the shared and the separating positions`() throws {
        for a in nonempty {
            for b in nonempty {
                let shared = (0..<10).filter { a.contains($0) && b.contains($0) }
                let between = (0..<10).filter {
                    !a.contains($0) && !b.contains($0)
                        && min(a.upperBound, b.upperBound) <= $0
                        && $0 < max(a.lowerBound, b.lowerBound)
                }

                #expect(a.intersection(b).map(Array.init) ?? [] == shared)
                #expect(a.gap(to: b).map(Array.init) ?? [] == between)

                let first = try discrete(a)
                let second = try discrete(b)
                #expect(first.relation(to: second) == a.relation(to: b))
                #expect(try first.intersection(second) == a.intersection(b).map(discrete))
                #expect(try first.gap(to: second) == a.gap(to: b).map(discrete))
            }
        }
    }

    @Test
    func `any comparable bound is classified`() {
        #expect(("a"..<"c").relation(to: "b"..<"d") == .overlaps)
        #expect((0.5..<1.0).relation(to: 1.0..<2.0) == .meets)
    }
}
