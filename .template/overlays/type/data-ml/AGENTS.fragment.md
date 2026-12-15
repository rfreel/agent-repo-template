### Data / ML / notebooks

- Notebooks are committed without outputs (checked by `mise run lint:notebooks`); put reusable code in `src/`.
- Raw data never goes in git: `data/` is ignored; record where data comes from in `docs/`.
- Seed every RNG and pin dataset versions so tests and reported numbers are reproducible.
- Long training runs are not part of `check`; keep a tiny smoke config that runs in seconds.
