extension Swift::Range where Bound: Comparable {

    public func relation(to other: Self) -> Interval.Relation? {
        Interval.Relation(self, other)
    }

    public func intersection(_ other: Self) -> Self? {
        let lower = Swift.max(lowerBound, other.lowerBound)
        let upper = Swift.min(upperBound, other.upperBound)

        guard lower < upper else { return nil }
        return lower..<upper
    }

    public func gap(to other: Self) -> Self? {
        switch relation(to: other) {
        case .before: upperBound..<other.lowerBound
        case .after: other.upperBound..<lowerBound
        default: nil
        }
    }
}
