#if Pair
    public import Pair
#endif

extension Interval {

    public enum Endpoint: Sendable, Hashable, CaseIterable {

        case start

        case end
    }
}

extension Interval.Endpoint {

    @inlinable
    public static func opposite(
        of endpoint: Interval.Endpoint
    ) -> Interval.Endpoint {
        switch endpoint {
        case .start: return .end
        case .end: return .start
        }
    }

    @inlinable
    public var opposite: Interval.Endpoint {
        Self.opposite(of: self)
    }
}

#if !hasFeature(Embedded)
    extension Interval.Endpoint: Swift::Codable {}
#endif

#if Pair
    extension Interval.Endpoint {

        public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Interval.Endpoint, Payload>
    }
#endif
