### CLI

- Behaviour is specified by snapshot tests of `--help`, stdout, stderr and exit codes; update snapshots deliberately.
- Exit codes: 0 success, 1 runtime failure, 2 usage error. Errors go to stderr, data to stdout.
- Tests never touch the network or the real home directory; use temp dirs.
