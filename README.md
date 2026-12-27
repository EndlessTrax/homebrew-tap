# EndlessTrax Homebrew Tap

Personal macOS Homebrew tap for CLI tools and macOS terminal utilities published by EndlessTrax.

## Installation

### Individual Tools

```bash
brew install endlesstrax/tap/kura
brew install endlesstrax/tap/one-monokai-terminal
```

`kura` distributes prebuilt `darwin/arm64` and `darwin/amd64` binaries without requiring a local Go toolchain, and Homebrew automatically installs shell completions (`zsh`, `bash`, and `fish`). `one-monokai-terminal` installs macOS Terminal.app and Zsh theme assets into `pkgshare` along with a `zsh` `promptinit` function.

### Tap Explicitly

```bash
brew tap endlesstrax/tap
```

### Bootstrap via Brewfile

Install all listed tools using [Brewfile.example](./Brewfile.example):

```bash
brew bundle --file=Brewfile.example
```

## Available Tools

| Tool | Description | Status |
| :--- | :--- | :--- |
| [`kura`](https://github.com/EndlessTrax/kura) | Declarative macOS-native backup CLI for dotfiles and configs | Published (`v0.1.0`); updated via automated release PRs |
| [`one-monokai-terminal`](https://github.com/EndlessTrax/one-monokai-terminal) | Color profile for macOS Terminal.app and native Zsh prompt theme | Published (`v1.1.0`); updated via release PRs |

## Repository Layout

```text
homebrew-tap/
├── .github/
│   ├── workflows/
│   │   └── ci.yml               # macOS brew style/audit/install/test + Markdown lint
│   ├── .markdownlint-cli2.yaml  # Disables MD041 for .github Markdown templates
│   ├── dependabot.yml
│   └── pull_request_template.md
├── .markdownlint-cli2.yaml      # Repository Markdown lint configuration
├── Brewfile.example             # Example Brewfile for bootstrapping a new Mac
├── Casks/                       # Optional directory for macOS GUI casks
├── Formula/                     # Homebrew formulas updated from upstream tool releases
│   ├── kura.rb
│   └── one-monokai-terminal.rb
├── AGENTS.md
├── LICENSE
└── README.md
```

## Automated Formula Updates

Each tool repository owns its own build and release pipeline. For example, when [`EndlessTrax/kura`](https://github.com/EndlessTrax/kura) pushes a semver tag (`v*.*.*`), its release workflow:

1. Cross-compiles static `CGO_ENABLED=0` binaries for `darwin/arm64` and `darwin/amd64`.
2. Publishes tarballs (`kura_<version>_darwin_arm64.tar.gz`, `kura_<version>_darwin_amd64.tar.gz`) and `checksums.txt` to GitHub Releases.
3. Renders the updated `Formula/kura.rb` with the new version and SHA256 checksums.
4. Opens a `chore/kura-<tag>` pull request against `main` in this repository for CI validation and manual review before merge.

Other published formulas (such as [`EndlessTrax/one-monokai-terminal`](https://github.com/EndlessTrax/one-monokai-terminal)) are likewise updated via versioned pull requests validated by CI before manual merge.

## Local Validation

To validate this tap locally on macOS (Homebrew 7+ requires trusting local third-party taps before loading their formulas):

```bash
tap_dir="$(brew --repository)/Library/Taps/endlesstrax/homebrew-tap"
mkdir -p "$(dirname "$tap_dir")"
ln -sfn "$PWD" "$tap_dir"
brew trust endlesstrax/tap

brew audit --tap=endlesstrax/tap --strict --arch=all --except=version
```

Verify Ruby syntax, style, installation, and tests for the formulas under `Formula/`:

```bash
for f in "${tap_dir}"/Formula/*.rb; do
  ruby -c "$f"
done
brew style --except-cops FormulaAudit/ComponentsOrder "${tap_dir}"/Formula/*.rb
brew install --verbose endlesstrax/tap/kura
brew test --verbose endlesstrax/tap/kura
brew install --verbose endlesstrax/tap/one-monokai-terminal
brew test --verbose endlesstrax/tap/one-monokai-terminal
```

To clean up the local tap link afterwards:

```bash
brew untrust endlesstrax/tap
rm -f "$tap_dir"
```

## License

MIT — see [LICENSE](./LICENSE).
