### Library

- Public API = what the package exports. Changing it needs a CHANGELOG entry and a semver-correct bump.
- Every public item has a doc comment with a runnable example where the language supports doctests.
- No I/O, globals or logging configuration at import time.
