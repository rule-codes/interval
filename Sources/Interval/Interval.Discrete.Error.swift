extension Interval.Discrete {

    public enum Error: Swift::Error, Hashable, Sendable {
        case reversed
        case overflow
    }
}
