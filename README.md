# homebrew-tap

Homebrew formulas for tinkworks tools.

```bash
brew install tinkworks/tap/<formula>
```

| Formula | What it does | Intel Macs |
| --- | --- | --- |
| [`ci-setup`](https://github.com/tinkworks/ci-setup) | Gets a Rust CI job ready: code, toolchain, dependency cache. In a workflow, use its action. | no |
| [`ci-verdict`](https://github.com/tinkworks/ci-verdict) | Decides which CI checks a change needs, and whether they all passed. | no |
| [`erk`](https://github.com/tinkworks/erk) | Finds and removes secrets from text before it leaves your machine. | yes |
| [`lock-rules`](https://github.com/tinkworks/lock-rules) | Shows what a change did to `Cargo.lock`, and fails on the parts that need a person. | no |
| [`one-unit`](https://github.com/tinkworks/one-unit) | Runs one test, or lints one crate, and says whether it passed. | no |
| [`release-plan`](https://github.com/tinkworks/release-plan) | Decides what a push, tag or pull request would release. | no |
| [`repo-rules`](https://github.com/tinkworks/repo-rules) | Checks a repository's written rules without compiling anything. | no |
| [`reseetz`](https://github.com/tinkworks/reseetz) | A proxy to a model provider that keeps verifiable receipts. | yes |
| [`tot`](https://github.com/tinkworks/tot) | Small, fast decision models that classify, score and detect. | yes |

All of them run on Macs with Apple silicon and on Linux (x86-64 and arm64). They install the binaries of each
tool's GitHub release; nothing is compiled, but Homebrew on Linux still wants
[a C compiler](https://docs.brew.sh/Homebrew-on-Linux#requirements) for any formula without a bottle.

## Checks

CI runs `scripts/check.sh` on each pull request, on main and once a week: `brew style`, `brew audit --strict` for
every system and CPU, every archive's checksum, then an install and `brew test` of each formula on macOS and Linux.

## License

The formulas in this tap are licensed under the [MIT License](LICENSE). The tools they install keep their own licences:
FSL-1.1-ALv2 for all of them today.
