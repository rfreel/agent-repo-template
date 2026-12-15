### Mobile

- iOS: build and test from the command line with `xcodebuild -scheme <App> -destination 'platform=iOS Simulator,name=<device>' test`; keep logic in SwiftPM packages so `swift test` covers it without a simulator.
- Android: `./gradlew lint testDebugUnitTest`; instrumented tests (`connectedCheck`) need an emulator and are outside `check`.
- Cross-platform (React Native/Expo, Flutter): the JS/Dart unit tests are `check`; device runs are manual.
- Signing keys, keystores and provisioning profiles never go in git.
