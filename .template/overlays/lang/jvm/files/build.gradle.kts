plugins {
    kotlin("jvm") version "2.5.0"
    application
}

repositories { mavenCentral() }

dependencies {
    testImplementation(kotlin("test"))
}

kotlin { jvmToolchain(25) }

application { mainClass = "example.AppKt" }

tasks.test { useJUnitPlatform() }

// Dependency locking: `mise run gates` refreshes gradle.lockfile (commit it) and scans it with osv-scanner.
dependencyLocking { lockAllConfigurations() }
