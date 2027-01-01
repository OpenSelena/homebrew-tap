# OpenSelena Homebrew Tap

Homebrew tap for [LibreGet](https://github.com/OpenSelena/libreget), [Open Omni](https://github.com/OpenSelena/open-omni), and [Open Nami](https://github.com/OpenSelena/open-nami).

## Packages

| Package | Type | Platforms | Notes |
| :--- | :--- | :--- | :--- |
| [LibreGet](https://github.com/OpenSelena/libreget) | Cask | macOS | Desktop app (`LibreGet.app`) |
| [LibreGet CLI](https://github.com/OpenSelena/libreget) | Formula | macOS, Linux | Prebuilt binary (Linux arm64 builds from source with Rust); also runs as `libreget` |
| [Open Omni](https://github.com/OpenSelena/open-omni) | Formula | macOS, Linux | Prebuilt binary; also runs as `openomni`, `omni`, `oo` |
| [Open Nami](https://github.com/OpenSelena/open-nami) | Formula | macOS, Linux | Built from source with Rust; also runs as `opennami`, `nami`, `on` |

## Install

```sh
brew install OpenSelena/tap/libreget-cli
brew install OpenSelena/tap/open-omni
brew install OpenSelena/tap/open-nami
brew install --cask OpenSelena/tap/libreget
```

Or tap first:

```sh
brew tap OpenSelena/tap
brew install libreget-cli open-omni open-nami
brew install --cask libreget
```

Or add to a `Brewfile`:

```ruby
tap "OpenSelena/tap"
brew "libreget-cli"
brew "open-omni"
brew "open-nami"
cask "libreget"
```

### Trust prompts

If Homebrew requires explicit trust for third-party taps:

```sh
brew trust --tap OpenSelena/tap
# Or per package:
brew trust --formula OpenSelena/tap/libreget-cli
brew trust --formula OpenSelena/tap/open-nami
brew trust --cask OpenSelena/tap/libreget
```

## Upgrade and uninstall

```sh
brew update
brew upgrade libreget-cli open-omni open-nami
brew upgrade --cask libreget

brew uninstall libreget-cli open-omni open-nami
brew uninstall --cask libreget
brew untap OpenSelena/tap
```

Legacy `omniget` cask installs rename to `libreget` via [cask_renames.json](cask_renames.json).

## Maintaining

[tests.yml](.github/workflows/tests.yml) runs `brew test-bot` on macOS and Linux. Pushes to `main` check style and audit the tap; pull requests also build and test changed formulae.

After an upstream release, check for outdated packages and open a bump pull request:

```sh
brew livecheck --tap=OpenSelena/tap
brew bump-formula-pr --version=<version> OpenSelena/tap/open-nami
brew bump-cask-pr --version=<version> OpenSelena/tap/libreget
```

Update [Formula/open-omni.rb](Formula/open-omni.rb) and [Formula/libreget-cli.rb](Formula/libreget-cli.rb) by hand: change the version in each platform URL and update the SHA-256 digests from the release assets. `brew bump-formula-pr` does not support their per-platform URLs.

## Troubleshooting

If `brew update` fails or serves stale manifests:

```sh
brew update-reset && brew update
brew doctor
```

Report packaging issues at [OpenSelena/homebrew-tap/issues](https://github.com/OpenSelena/homebrew-tap/issues).

## License

MIT. See [LICENSE](LICENSE).
