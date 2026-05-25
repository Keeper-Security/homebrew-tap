# Keeper Security Homebrew Tap

Official Homebrew tap for Keeper Security's command-line tools.

## Usage

Once the first formula is published, install with:

```sh
brew install Keeper-Security/tap/kpr
```

Or add the tap explicitly and use short names:

```sh
brew tap Keeper-Security/tap
brew install kpr
```

## What's here

This repository hosts Homebrew formulae for Keeper Security's CLI tools.
Each formula is automatically maintained by its source repository's release
pipeline — `Keeper-Security/commander-rust` publishes `kpr.rb` here on each
release, etc.

## Tools

| Formula | Source repository |
|---------|-------------------|
| `kpr` | [Keeper-Security/commander-rust](https://github.com/Keeper-Security/commander-rust) — Keeper Commander CLI (Rust) |

*(More tools will be added as they are released.)*

## Status

This tap is bootstrapping. The first formula will land with the inaugural
`kpr` release.
