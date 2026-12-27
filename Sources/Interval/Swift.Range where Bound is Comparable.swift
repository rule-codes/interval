extension Swift::Range where Bound: Comparable {

    @inlinable
    public func relation(to other: Self) -> Interval.Relation? {
        Interval.Relation(self, other)
    }

    @inlinable
    public func intersection(_ other: Self) -> Self? {
        let lower = Swift.max(lowerBound, other.lowerBound)
        let upper = Swift.min(upperBound, other.upperBound)

        guard lower < upper else { return nil }
        return lower..<upper
    }

    @inlinable
    public func gap(to other: Self) -> Self? {
        guard !isEmpty, !other.isEmpty else { return nil }

        if upperBound < other.lowerBound { return upperBound..<other.lowerBound }
        if other.upperBound < lowerBound { return other.upperBound..<lowerBound }
        return nil
    }
}
