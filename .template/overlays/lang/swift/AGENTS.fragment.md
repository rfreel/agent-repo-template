### Swift

- SwiftPM is the source of truth (`Package.swift`); app targets that need Xcode use `xcodebuild` from a scheme.
- One test: `swift test --filter ExampleTests`. Format/lint: `swift format` (bundled with Swift 6+).
