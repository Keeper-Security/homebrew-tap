# Keeper Security Homebrew Tap

The official Homebrew tap for Keeper Security command-line tools.

## Install

```sh
brew install keeper-security/tap/ksm
```

Homebrew 6.0 and later prompts for tap trust on the first install.
To pre-approve the tap (useful in CI or when installing multiple tools from this tap), trust it first:

```sh
brew tap keeper-security/tap
brew trust keeper-security/tap
brew install ksm
```

In a Brewfile:

```ruby
tap "keeper-security/tap", trusted: true
brew "ksm"
```

On networks that block HTTPS to GitHub, pass the repository URL explicitly:

```sh
brew tap keeper-security/tap https://github.com/Keeper-Security/homebrew-tap
```

See [Homebrew Tap Trust](https://docs.brew.sh/Tap-Trust) for background on why the trust prompt exists.

## Tools

| Formula | Description | Docs |
|---------|-------------|------|
| `ksm` | Keeper Secrets Manager CLI | [docs.keeper.io](https://docs.keeper.io/secrets-manager/secrets-manager/secrets-manager-command-line-interface) |

## Support

For `ksm` bugs or installation problems, open an issue at [Keeper-Security/secrets-manager](https://github.com/Keeper-Security/secrets-manager/issues).
