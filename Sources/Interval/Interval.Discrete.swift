internal import Addition
internal import Cardinal
internal import Carrier
public import Ordinal
internal import Subtraction

extension Interval {

    public struct Discrete<Position: Ordinal.`Protocol`> {
        public let start: Position

        public let end: Position

        @inlinable
        public init(start: Position, count: Position.Count) throws(Error) {
            let end: Position
            do {
                end = try start.advance.exact(by: count)
            } catch {
                throw .overflow
            }

            try self.init(start: start, end: end)
        }

        @inlinable
        public init(start: Position, end: Position) throws(Error) {
            guard start.ordinal <= end.ordinal else {
                throw .reversed
            }

            self.start = start
            self.end = end
        }

        @inlinable
        internal init?(nonemptyFrom start: Position, to end: Position) {
            guard start.ordinal < end.ordinal else { return nil }

            self.start = start
            self.end = end
        }
    }
}

extension Interval.Discrete: Swift::Sendable where Position: Swift::Sendable {}

extension Interval.Discrete: Swift::Equatable {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.start.ordinal == rhs.start.ordinal && lhs.end.ordinal == rhs.end.ordinal
    }
}

extension Interval.Discrete: Swift::Hashable {

    public func hash(into hasher: inout Hasher) {
        hasher.combine(start.ordinal)
        hasher.combine(end.ordinal)
    }
}

extension Interval.Discrete where Position: Comparable {

    @inlinable
    public init(_ range: Swift::Range<Position>) throws(Error) {
        try self.init(start: range.lowerBound, end: range.upperBound)
    }

    @inlinable
    public var range: Swift::Range<Position> {
        start..<end
    }
}

extension Interval.Discrete {
    @inlinable
    public var count: Position.Count {
        start.distance.unchecked(to: end)
    }

    @inlinable
    public var isEmpty: Bool {
        start.ordinal == end.ordinal
    }

    @inlinable
    public func contains(_ position: Position) -> Bool {
        let value = position.ordinal
        return value >= start.ordinal && value < end.ordinal
    }

    @inlinable
    public func translated(
        by offset: consuming Position.Offset
    ) throws(Ordinal.Error) -> Self {
        let translatedStart = try start + offset
        do {
            return try Self(start: translatedStart, count: count)
        } catch {
            throw .overflow
        }
    }
}

extension Interval.Discrete {

    @inlinable
    public func relation(to other: Self) -> Interval.Relation? {
        Interval.Relation(
            from: start.ordinal,
            to: end.ordinal,
            otherFrom: other.start.ordinal,
            otherTo: other.end.ordinal
        )
    }

    @inlinable
    public func intersection(_ other: Self) -> Self? {
        let lower = start.ordinal < other.start.ordinal ? other.start : start
        let upper = other.end.ordinal < end.ordinal ? other.end : end
        return Self(nonemptyFrom: lower, to: upper)
    }

    @inlinable
    public func gap(to other: Self) -> Self? {
        switch relation(to: other) {
        case .before: Self(nonemptyFrom: end, to: other.start)
        case .after: Self(nonemptyFrom: other.end, to: start)
        default: nil
        }
    }
}
