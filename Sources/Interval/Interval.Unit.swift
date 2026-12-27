extension Interval {

    public struct Unit<Scalar: BinaryFloatingPoint> {

        @usableFromInline internal var _storage: Scalar

        @inlinable
        public init?(_ value: Scalar) {
            guard value.isFinite && value >= 0 && value <= 1 else { return nil }
            self._storage = value
        }

        @inlinable
        public init(clamping value: Scalar) {
            self._storage = min(value > 0 ? value : 0, 1)
        }

        @inlinable
        internal init(bounded value: Scalar) {
            self._storage = value
        }
    }
}

extension Interval.Unit {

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
    public static var zero: Self { Self(clamping: 0) }

    @inlinable
    public static var one: Self { Self(clamping: 1) }

    @inlinable
    public static var half: Self { Self(clamping: Scalar(0.5)) }
}

extension Interval.Unit {

    @inlinable
    public var complement: Self {
        Self(bounded: Self.one._storage - _storage)
    }

    @inlinable
    public func interpolated(to other: Self, at t: Self) -> Self {
        Self(clamping: _storage * t.complement._storage + other._storage * t._storage)
    }
}

extension Interval.Unit {

    @inlinable
    public static func * (lhs: Self, rhs: Self) -> Self {
        Self(bounded: lhs._storage * rhs._storage)
    }

    @inlinable
    public static func *= (lhs: inout Self, rhs: Self) {
        lhs = lhs * rhs
    }
}

#if !hasFeature(Embedded)
    extension Interval.Unit: Swift::Codable where Scalar: Swift::Codable {

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let value = try container.decode(Scalar.self)
            guard let unit = Self(value) else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Value \(value) out of bounds for Interval.Unit (expected [0, 1])"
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
        precondition(scalar >= 0 && scalar <= 1)

        self._storage = scalar
    }
}

extension Interval.Unit: Swift::ExpressibleByIntegerLiteral
where Scalar: Swift::ExpressibleByIntegerLiteral {

    public typealias IntegerLiteralType = Scalar.IntegerLiteralType

    @inlinable
    public init(integerLiteral value: IntegerLiteralType) {
        let scalar = Scalar(integerLiteral: value)
        precondition(scalar >= 0 && scalar <= 1)

        self._storage = scalar
    }
}

extension Interval.Unit: Swift::Hashable {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(_storage)
    }
}
