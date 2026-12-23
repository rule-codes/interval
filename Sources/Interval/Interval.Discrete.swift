internal import Addition
internal import Cardinal
internal import Carrier
public import Ordinal
internal import Subtraction

extension Interval {

    public struct Discrete<Position: Ordinal.`Protocol`> {
        public let start: Position

        public let end: Position

        public init(start: Position, count: Position.Count) throws(Error) {
            let end: Position
            do {
                end = try start.advance.exact(by: count)
            } catch {
                throw .overflow
            }

            self.start = start
            self.end = end
        }

        public init(start: Position, end: Position) throws(Error) {
            guard start.ordinal <= end.ordinal else {
                throw .reversed
            }

            self.start = start
            self.end = end
        }

        internal init(validatedStart start: Position, end: Position) {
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

    public init(_ range: Swift::Range<Position>) throws(Error) {
        try self.init(start: range.lowerBound, end: range.upperBound)
    }

    public var range: Swift::Range<Position> {
        start..<end
    }
}

extension Interval.Discrete {
    public var count: Position.Count {
        start.distance.unchecked(to: end)
    }

    public var isEmpty: Bool {
        start.ordinal == end.ordinal
    }

    public func contains(_ position: Position) -> Bool {
        let value = position.ordinal
        return value >= start.ordinal && value < end.ordinal
    }

    public func translated(
        by offset: consuming Position.Offset
    ) throws(Ordinal.Error) -> Self {
        let translatedStart = try start + offset
        let span = start.distance.unchecked(to: end)
        let translatedEnd: Position
        do {
            translatedEnd = try translatedStart.advance.exact(by: span)
        } catch {
            throw .overflow
        }

        return Self(
            validatedStart: translatedStart,
            end: translatedEnd
        )
    }
}

extension Interval.Discrete {

    public func relation(to other: Self) -> Interval.Relation? {
        Interval.Relation(
            start.ordinal..<end.ordinal,
            other.start.ordinal..<other.end.ordinal
        )
    }

    public func intersection(_ other: Self) -> Self? {
        let lower = start.ordinal < other.start.ordinal ? other.start : start
        let upper = other.end.ordinal < end.ordinal ? other.end : end

        guard lower.ordinal < upper.ordinal else { return nil }
        return Self(validatedStart: lower, end: upper)
    }

    public func gap(to other: Self) -> Self? {
        switch relation(to: other) {
        case .before: Self(validatedStart: end, end: other.start)
        case .after: Self(validatedStart: other.end, end: start)
        default: nil
        }
    }
}
