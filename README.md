# interval

Use this package when you need a validated interval value instead of a pair of loose numbers.

`Interval.Relation` says how one half-open interval stands to another, for `Interval.Discrete` and for a `Range` of any `Comparable` bound. An empty interval has no relation, no intersection and no gap: each of the three is `nil`.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/interval", branch: "main")`
- `.product(name: "Interval", package: "interval")`

## Products

- `Interval` (library)

## Traits

- `Finite`
- `Pair`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Interval

- `Interval` (enum)
- `Interval.Bound` (enum)
- `Interval.Bound.Value` (typealias)
- `Interval.Boundary` (enum)
- `Interval.Boundary.Value` (typealias)
- `Interval.Discrete` (struct)
- `Interval.Discrete.Error` (enum)
- `Interval.Endpoint` (enum)
- `Interval.Endpoint.Value` (typealias)
- `Interval.Relation` (enum)
- `Interval.Unit` (struct)
- `Interval.Unit.FloatLiteralType` (typealias)
- `Interval.Unit.IntegerLiteralType` (typealias)
