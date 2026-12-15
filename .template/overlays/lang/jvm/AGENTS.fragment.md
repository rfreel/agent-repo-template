### Kotlin / Java (Gradle)

- Always use `./gradlew`, never a global `gradle` (setup creates the wrapper; commit it).
- One test: `./gradlew test --tests "example.AppTest"`. Lint+format: ktlint.
- Java-only repo: replace `kotlin("jvm")` with `java`, add JUnit via the BOM (`org.junit:junit-bom`).
- `mise run gates` refreshes `gradle.lockfile` (commit it) and scans it with osv-scanner.
