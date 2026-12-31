# homebrew-tap

Homebrew formulas for tinkworks tools. Install one by its full name:

```bash
brew install tinkworks/tap/erk
brew upgrade tinkworks/tap/erk
```

The full name matters: Homebrew 6 and later load a formula of a tap that isn't Homebrew's own only once you trust it,
and installing it by its full name trusts that one formula ([Tap Trust](https://docs.brew.sh/Tap-Trust)).

| Formula | What it does | Intel Macs |
| --- | --- | --- |
| [`ci-setup`](https://github.com/tinkworks/ci-setup) | Fetch code, Rust toolchain and dependency cache for a CI job at once | no |
| [`ci-verdict`](https://github.com/tinkworks/ci-verdict) | Decide which CI checks a change needs and whether they all passed | no |
| [`erk`](https://github.com/tinkworks/erk) | Find and remove secrets from text before it leaves your machine | yes |
| [`lock-rules`](https://github.com/tinkworks/lock-rules) | Show what a change did to Cargo.lock and fail on what needs a person | no |
| [`muztazh`](https://github.com/tinkworks/muztazh) | Set up cargo and Gradle for a muztazh package cache and manage its tokens | no |
| [`nagz`](https://github.com/tinkworks/nagz) | Standalone Rust linter for clippy's checks that need no compiling | no |
| [`one-unit`](https://github.com/tinkworks/one-unit) | Run one test or lint one crate and say whether it passed | no |
| [`pgmem`](https://github.com/tinkworks/pgmem) | In-memory Postgres-wire-compatible database for tests | yes |
| [`pgmig`](https://github.com/tinkworks/pgmig) | Postgres schema migrations from plain SQL | yes |
| [`release-plan`](https://github.com/tinkworks/release-plan) | Decide what a push, tag or pull request would release | no |
| [`repo-rules`](https://github.com/tinkworks/repo-rules) | Check a repository's written rules without compiling anything | no |
| [`reseetz`](https://github.com/tinkworks/reseetz) | Proxy to a model provider that keeps verifiable receipts of what it said | yes |
| [`tlala`](https://github.com/tinkworks/tlala) | Model checker for TLA+ specifications that needs no Java | no |
| [`tot`](https://github.com/tinkworks/tot) | Eval and regression gate for small decision models | yes |

Every formula has a build for Macs with Apple silicon and for Linux on x86-64 and arm64. They install the binaries of
each tool's GitHub release; nothing is compiled, but Homebrew on Linux still wants
[a C compiler](https://docs.brew.sh/Homebrew-on-Linux#requirements).

In a GitHub workflow, use ci-setup's action instead of its formula.

## Checks

CI (`.github/workflows/ci.yml`) runs on each pull request, on main and once a week:

- `scripts/check.sh names`: each formula's class, homepage and URLs fit its name, and its description is the one in the
  table above. A formula with a new description needs a change here too.
- `brew style` and `brew audit --strict`, the audit for every system and CPU.
- The checksum of every archive, then an install and `brew test`, on an Apple silicon Mac and on x86-64 Linux. A pull
  request does this for the formulas it changes; every other run, and a change to the checks, for all of them.

`scripts/check.sh names` and `scripts/check-test.sh` need no Homebrew. The other checks install the tools: leave them
to CI.

## License

The formulas in this tap are licensed under the [MIT License](LICENSE). The tools keep their own licenses: see the
`license` line of each formula.
