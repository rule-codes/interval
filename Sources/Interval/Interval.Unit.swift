extension Interval {

    public struct Unit<Scalar: BinaryFloatingPoint> {

        @usableFromInline internal var _storage: Scalar

        @inlinable
        public init?(_ value: Scalar) {
            guard value.isFinite && value >= 0 && value <= 1 else { return nil }
            self._storage = value
        }

        @inlinable
        public init(
            _unchecked: Void,
            _ value: Scalar
        ) {
            precondition(value.isFinite, "Interval.Unit requires finite values")
            precondition(value >= 0 && value <= 1, "Interval.Unit requires value in [0, 1]")
            self._storage = value
        }

        @inlinable
        public init(clamping value: Scalar) {
            if value.isNaN {
                self._storage = 0
            } else {
                self._storage = min(max(value, 0), 1)
            }
        }
    }
}

extension Interval.Unit {

    /// The progress of `value` through `range`, clamped into the unit interval: `range.progress(of: value)`
    /// taken by `init(clamping:)`, so values below the range give 0, values above it 1, and NaN 0.
    @inlinable
    public init(progress value: Scalar, through range: ClosedRange<Scalar>) {
        self.init(clamping: range.progress(of: value))
    }
}

extension Interval.Unit {

    @inlinable
    public var underlying: Scalar { _storage }
}

extension Interval.Unit: Swift::Sendable where Scalar: Swift::Sendable {}

extension Interval.Unit {

    @inlinable
    public static var zero: Self { Self(_unchecked: (), 0) }

    @inlinable
    public static var one: Self { Self(_unchecked: (), 1) }

    @inlinable
    public static var half: Self { Self(_unchecked: (), Scalar(0.5)) }
}

extension Interval.Unit {

    @inlinable
    public var complement: Self {

        Self(_unchecked: (), min(max(1 - _storage, 0), 1))
    }

    @inlinable
    public func interpolated(to other: Self, at t: Self) -> Self {

        let result = _storage * (1 - t._storage) + other._storage * t._storage
        return Self(_unchecked: (), min(max(result, 0), 1))
    }
}

extension Interval.Unit {

    @inlinable
    public static func * (lhs: Self, rhs: Self) -> Self {

        Self(_unchecked: (), min(max(lhs._storage * rhs._storage, 0), 1))
    }

    @inlinable
    public static func *= (lhs: inout Self, rhs: Self) {
        lhs = lhs * rhs
    }
}

@available(*, deprecated, renamed: "Interval.Unit")
public typealias Opacity<Scalar: BinaryFloatingPoint> = Interval.Unit<Scalar>

@available(*, deprecated, renamed: "Interval.Unit")
public typealias Alpha<Scalar: BinaryFloatingPoint> = Interval.Unit<Scalar>

#if !hasFeature(Embedded)
    extension Interval.Unit: Swift::Codable where Scalar: Swift::Codable {

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let value = try container.decode(Scalar.self)
            guard let unit = Self(value) else {
                throw DecodingError.dataCorrupted(
                    DecodingError.Context(
                        codingPath: decoder.codingPath,
                        debugDescription:
                            "Value \(value) out of bounds for Interval.Unit (expected [0, 1])"
                    )
                )
            }
            self = unit
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(_storage)
        }
    }
#endif

extension Interval.Unit: Swift::Comparable {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs._storage < rhs._storage
    }
}

extension Interval.Unit: Swift::Equatable {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs._storage == rhs._storage
    }
}

extension Interval.Unit: Swift::ExpressibleByFloatLiteral
where Scalar: Swift::ExpressibleByFloatLiteral {

    public typealias FloatLiteralType = Scalar.FloatLiteralType

    @inlinable
    public init(floatLiteral value: FloatLiteralType) {
        let scalar = Scalar(floatLiteral: value)
        precondition(
            scalar.isFinite && scalar >= 0 && scalar <= 1,
            "Float literal must be finite and in [0, 1]"
        )

        self._storage = scalar
    }
}

extension Interval.Unit: Swift::ExpressibleByIntegerLiteral
where Scalar: Swift::ExpressibleByIntegerLiteral {

    public typealias IntegerLiteralType = Scalar.IntegerLiteralType

    @inlinable
    public init(integerLiteral value: IntegerLiteralType) {
        let scalar = Scalar(integerLiteral: value)
        precondition(
            scalar >= 0 && scalar <= 1,
            "Integer literal must be 0 or 1"
        )

        self._storage = scalar
    }
}

extension Interval.Unit: Swift::Hashable {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(_storage)
    }
}
