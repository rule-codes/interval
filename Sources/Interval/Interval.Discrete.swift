internal import Addition
internal import Cardinal
internal import Carrier
public import Ordinal
internal import Subtraction

extension Interval {

    public struct Discrete<Position: Ordinal.`Protocol`> {
        public let start: Position

        public let end: Position

        public enum Error: Swift::Error, Hashable, Sendable {
            case reversed
            case overflow
        }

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

        private init(validatedStart start: Position, end: Position) {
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
        precondition(
            start <= end,
            "Position Comparable order must agree with its ordinal order"
        )
        return start..<end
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
