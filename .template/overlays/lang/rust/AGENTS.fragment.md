### Rust

- Toolchain is pinned in `rust-toolchain.toml`; lint levels live in `[lints]` in `Cargo.toml`.
- One test: `cargo test name`. Clippy runs with `-D warnings`: fix, or `#[expect(clippy::x, reason = "...")]`.
- Change the lockfile with `cargo update --precise`, never a blanket `cargo update`.
