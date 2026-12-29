# level

Use this package when a value is a level in decibels: a power level or an amplitude level, each against its reference.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/level", branch: "main")`
- `.product(name: "Level", package: "level")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Level` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Level

- `Level` (enum)
- `Level.Amplitude` (enum)
- `Level.Amplitude.Value` (typealias)
- `Level.Power` (enum)
- `Level.Power.Value` (typealias)
