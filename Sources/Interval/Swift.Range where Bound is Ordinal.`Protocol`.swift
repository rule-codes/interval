internal import Addition
internal import Cardinal
internal import Carrier
public import Ordinal
internal import Subtraction

extension Swift::Range where Bound: Ordinal.`Protocol` {

    public init(_ interval: Interval.Discrete<Bound>) {
        self = interval.start..<interval.end
    }
}
