extension Swift::ClosedRange where Bound: BinaryFloatingPoint {

    @inlinable
    public func progress(of value: Bound) -> Bound {
        guard lowerBound < upperBound else { return value < lowerBound ? 0 : 1 }
        return (value - lowerBound) / (upperBound - lowerBound)
    }
}
