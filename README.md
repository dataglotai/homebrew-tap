# Dataglot Homebrew Tap

Homebrew formulae for [Dataglot](https://github.com/dataglotai/dataglot) —
the Rust-native federated SQL engine with plan-time governance.

## Install

```sh
brew install dataglotai/tap/dataglot
```

or

```sh
brew tap dataglotai/tap
brew install dataglot
```

Prebuilt binaries are provided for macOS (arm64 / x86_64) and Linux
(arm64 / x86_64), resolved from the [dataglot GitHub Releases](https://github.com/dataglotai/dataglot/releases).

## Publishing a new version

Each Dataglot release renders `dataglot.rb` (version + per-artifact sha256s)
and attaches it as a release asset. To publish it here, copy that file to
`Formula/dataglot.rb` and commit. See `docs/install.md` in the main repo.
