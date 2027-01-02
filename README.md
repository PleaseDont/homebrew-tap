# homebrew-tap

[![Update casks](https://github.com/PleaseDont/homebrew-tap/actions/workflows/update-casks.yml/badge.svg)](https://github.com/PleaseDont/homebrew-tap/actions/workflows/update-casks.yml)

A personal [Homebrew](https://brew.sh) cask tap for macOS. Casks follow the Homebrew Cask style guide and are checked for upstream releases automatically with GitHub Actions.

## Installation

Install [Homebrew](https://brew.sh) first, then add this tap and install a cask:

```sh
brew tap PleaseDont/tap
brew install --cask PleaseDont/tap/clashlite
brew install --cask PleaseDont/tap/keeva
```

Replace `clashlite` or `keeva` with any cask name listed in [Available software](#available-software).

## Updating

```sh
brew update                              # Refresh Homebrew and this tap
brew upgrade --cask clashlite            # Upgrade Clash Lite
brew upgrade --cask --greedy keeva       # Upgrade Keeva even though it can update itself
```

Keeva checks for and installs its own updates, so Homebrew treats it as automatically updated and only upgrades it when `--greedy` is passed. Clash Lite is upgraded by Homebrew as usual.

## Available software

| Cask        | Description                                                              | Architecture          | macOS requirement | Upstream                                                        |
| ----------- | ------------------------------------------------------------------------ | --------------------- | ----------------- | --------------------------------------------------------------- |
| `clashlite` | Lightweight desktop proxy client built with Rust, NSH, and Concord.     | Apple Silicon, Intel  | 13 Ventura or later | [ClashLite/Clash-Lite](https://github.com/ClashLite/Clash-Lite) |
| `keeva`     | Local-first KeePass (KDBX 4.0 / 4.1) password manager with a Rust core. | Apple Silicon         | 15 Sequoia or later | [iamdennisme/keeva](https://github.com/iamdennisme/keeva)       |

## Automation

- **Update casks** runs every 8 hours and can also be started manually from the Actions tab with `workflow_dispatch`.
- The workflow uses [LanikSJ/homebrew-bump-cask](https://github.com/LanikSJ/homebrew-bump-cask) to run `brew livecheck` on both casks. When an upstream release is newer than the version in the cask, the action runs `brew bump-cask-pr`, which updates the version and checksums in a pull request.
- To enable the workflow, create a repository secret named `BUMP_CASK_TOKEN`. It must contain a GitHub personal access token with the `public_repo` and `workflow` scopes (or the equivalent access for this repository). The default `GITHUB_TOKEN` is not sufficient because the action creates a fork and opens a pull request.
- After an update PR is opened, the same workflow squash-merges open `bump-*` pull requests authored by the repository owner and deletes their head branches after merging. If the pull request can be merged immediately, the workflow merges it directly.
- If branch protection prevents an immediate merge, the workflow enables GitHub auto-merge so the PR is merged once all requirements pass. This fallback requires **Allow auto-merge** to be enabled in the repository settings. If required reviews or status checks are configured, GitHub still waits for them; a required human review means the update is not fully unattended.

Each application is distributed under its own upstream license; see the upstream repositories for details.
