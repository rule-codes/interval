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

    public init?<Bound: Comparable>(_ first: Swift::Range<Bound>, _ second: Swift::Range<Bound>) {
        guard !first.isEmpty, !second.isEmpty else { return nil }

        if first.upperBound < second.lowerBound {
            self = .before
        } else if first.upperBound == second.lowerBound {
            self = .meets
        } else if second.upperBound < first.lowerBound {
            self = .after
        } else if second.upperBound == first.lowerBound {
            self = .metBy
        } else if first.lowerBound == second.lowerBound {
            self =
                first.upperBound == second.upperBound
                ? .equal : first.upperBound < second.upperBound ? .starts : .startedBy
        } else if first.upperBound == second.upperBound {
            self = first.lowerBound < second.lowerBound ? .finishedBy : .finishes
        } else if first.lowerBound < second.lowerBound {
            self = first.upperBound < second.upperBound ? .overlaps : .contains
        } else {
            self = first.upperBound < second.upperBound ? .during : .overlappedBy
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
        var intervals = InlineArray<15, Swift::Range<Int>>(repeating: 0..<1)
        var index = 0
        for lower in 0..<5 {
            for upper in lower + 1..<6 {
                intervals[index] = lower..<upper
                index += 1
            }
        }

        var relations = Set<Self>(minimumCapacity: 13)
        for second in intervals.indices {
            let b = intervals[second]
            for first in intervals.indices where Self(intervals[first], b) == self {
                for third in intervals.indices where Self(b, intervals[third]) == next {
                    if let relation = Self(intervals[first], intervals[third]) {
                        relations.insert(relation)
                    }
                }
            }
        }

        return relations
    }
}

#if !hasFeature(Embedded)
    extension Interval.Relation: Swift::Codable {}
#endif
