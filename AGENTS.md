# Agent instructions

- Build and test: `cargo fmt --all --check`, `cargo clippy --all-targets -- -D warnings`, `cargo test`.
- Never commit secrets. Never weaken certificate or host-key checks.
- Pin every new GitHub Action to a full commit SHA.
- One change per pull request, with a test for bug fixes.
