extension Interval {

    public enum Relation: Sendable, Hashable, CaseIterable {

        case before

        case meets

        case overlaps

        case starts

        case during

        case finishes

        case equal

        case finishedBy

        case contains

        case startedBy

        case overlappedBy

        case metBy

        case after
    }
}

extension Interval.Relation {

    @inlinable
    public init?<Bound: Comparable>(_ first: Swift::Range<Bound>, _ second: Swift::Range<Bound>) {
        self.init(
            from: first.lowerBound,
            to: first.upperBound,
            otherFrom: second.lowerBound,
            otherTo: second.upperBound
        )
    }

    @inlinable
    internal init?<Bound: Comparable>(
        from start: Bound,
        to end: Bound,
        otherFrom otherStart: Bound,
        otherTo otherEnd: Bound
    ) {
        guard start < end, otherStart < otherEnd else { return nil }

        if end < otherStart {
            self = .before
        } else if end == otherStart {
            self = .meets
        } else if otherEnd < start {
            self = .after
        } else if otherEnd == start {
            self = .metBy
        } else if start == otherStart {
            self = end == otherEnd ? .equal : end < otherEnd ? .starts : .startedBy
        } else if end == otherEnd {
            self = start < otherStart ? .finishedBy : .finishes
        } else if start < otherStart {
            self = end < otherEnd ? .overlaps : .contains
        } else {
            self = end < otherEnd ? .during : .overlappedBy
        }
    }

    public var inverse: Self {
        switch self {
        case .before: .after
        case .meets: .metBy
        case .overlaps: .overlappedBy
        case .starts: .startedBy
        case .during: .contains
        case .finishes: .finishedBy
        case .equal: .equal
        case .finishedBy: .finishes
        case .contains: .during
        case .startedBy: .starts
        case .overlappedBy: .overlaps
        case .metBy: .meets
        case .after: .before
        }
    }

    public func composed(with next: Self) -> Set<Self> {
        var relations = Set<Self>(minimumCapacity: 13)
        Self.forEachInterval { start, end in
            Self.forEachInterval { firstStart, firstEnd in
                guard Self(from: firstStart, to: firstEnd, otherFrom: start, otherTo: end) == self else { return }
                Self.forEachInterval { thirdStart, thirdEnd in
                    guard Self(from: start, to: end, otherFrom: thirdStart, otherTo: thirdEnd) == next,
                        let relation = Self(from: firstStart, to: firstEnd, otherFrom: thirdStart, otherTo: thirdEnd)
                    else { return }
                    relations.insert(relation)
                }
            }
        }
        return relations
    }

    private static func forEachInterval(_ body: (_ start: Int, _ end: Int) -> Void) {
        for start in 0..<5 {
            for end in start + 1..<6 {
                body(start, end)
            }
        }
    }
}

#if !hasFeature(Embedded)
    extension Interval.Relation: Swift::Codable {}
#endif
