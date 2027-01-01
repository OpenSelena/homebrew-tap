# OpenSelena Homebrew Tap

Homebrew tap for [LibreGet](https://github.com/OpenSelena/libreget), [Open Omni](https://github.com/OpenSelena/open-omni), and [Open Nami](https://github.com/OpenSelena/open-nami).

## Packages

| Package | Type | Platforms | Install note |
| :--- | :--- | :--- | :--- |
| [LibreGet](https://github.com/OpenSelena/libreget) | Cask | macOS | Desktop app (`LibreGet.app`) |
| [Open Omni](https://github.com/OpenSelena/open-omni) | Formula | macOS, Linux | Prebuilt binary; aliases `openomni`, `omni`, `oo` |
| [Open Nami](https://github.com/OpenSelena/open-nami) | Formula | macOS, Linux | Built from source with Rust; aliases `opennami`, `nami`, `on` |

## Install

```sh
brew install OpenSelena/tap/open-omni
brew install OpenSelena/tap/open-nami
brew install --cask OpenSelena/tap/libreget
```

Or tap first:

```sh
brew tap OpenSelena/tap
brew install open-omni open-nami
brew install --cask libreget
```

Or add to a `Brewfile`:

```ruby
tap "OpenSelena/tap"
brew "open-omni"
brew "open-nami"
cask "libreget"
```

### Trust prompts

If Homebrew requires explicit trust for third-party taps:

```sh
brew trust --tap OpenSelena/tap
# Or per package:
brew trust --formula OpenSelena/tap/open-nami
brew trust --cask OpenSelena/tap/libreget
```

## Upgrade and uninstall

```sh
brew update
brew upgrade open-omni open-nami
brew upgrade --cask libreget

brew uninstall open-omni open-nami
brew uninstall --cask libreget
brew untap OpenSelena/tap
```

Legacy `omniget` cask installs rename to `libreget` via [cask_renames.json](cask_renames.json).

## Sync and checks

- [sync.yml](.github/workflows/sync.yml) runs [scripts/sync_tap.py](scripts/sync_tap.py) every 15 minutes, on `workflow_dispatch`, and on `repository_dispatch` (`release-published`). It checks GitHub Releases for `OpenSelena/open-nami`, `OpenSelena/open-omni`, and `OpenSelena/libreget`, then updates manifests and SHA-256 digests.
- [tests.yml](.github/workflows/tests.yml) runs `ruby -c` and verifies download URLs, SHA-256 digests, and `cask_renames.json` on pushes and pull requests to `main`.

## Troubleshooting

If `brew update` fails or serves stale manifests:

```sh
brew update-reset && brew update
brew doctor
```

Report packaging issues at [OpenSelena/homebrew-tap/issues](https://github.com/OpenSelena/homebrew-tap/issues).

## License

MIT. See [LICENSE](LICENSE).
