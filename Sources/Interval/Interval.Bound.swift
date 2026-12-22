#if Pair
    public import Pair
#endif

extension Interval {

    public enum Bound: Sendable, Hashable, CaseIterable {

        case lower

        case upper
    }
}

extension Interval.Bound {

    @inlinable
    public static func opposite(of bound: Interval.Bound) -> Interval.Bound {
        switch bound {
        case .lower: return .upper
        case .upper: return .lower
        }
    }

    @inlinable
    public var opposite: Interval.Bound {
        Self.opposite(of: self)
    }
}

#if !hasFeature(Embedded)
    extension Interval.Bound: Swift::Codable {}
#endif

#if Pair
    extension Interval.Bound {

        public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Interval.Bound, Payload>
    }
#endif
