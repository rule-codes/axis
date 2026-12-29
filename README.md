# axis

Use this package when a value must name one coordinate axis of an N-dimensional space by its index, so that an axis of a 2D space cannot be passed where a 3D axis is expected.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/axis", branch: "main")`
- `.product(name: "Axis", package: "axis")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Axis` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Axis

- `Axis` (struct)
- `Axis.Error` (enum)
