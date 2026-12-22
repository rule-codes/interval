#if Pair
    public import Pair
#endif

extension Interval {

    public enum Boundary: Sendable, Hashable, CaseIterable {

        case closed

        case open
    }
}

extension Interval.Boundary {

    @inlinable
    public static func opposite(
        of boundary: Interval.Boundary
    ) -> Interval.Boundary {
        switch boundary {
        case .closed: return .open
        case .open: return .closed
        }
    }

    @inlinable
    public var opposite: Interval.Boundary {
        Self.opposite(of: self)
    }

    @inlinable
    public var toggled: Interval.Boundary { opposite }
}

#if !hasFeature(Embedded)
    extension Interval.Boundary: Swift::Codable {}
#endif

#if Pair
    extension Interval.Boundary {

        public typealias Value<Payload: ~Copyable & ~Escapable> = Pair<Interval.Boundary, Payload>
    }
#endif
