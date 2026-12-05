# EndlessTrax Homebrew Tap

This is my personal Homebrew tap that hosts CLI tools I develop.

## Installation

```bash
brew tap endlesstrax/tap
```

## Available Tools

- `kura` - Declarative macOS-native backup CLI for dotfiles and configs

## Usage

### Installing individual tools:
```bash
brew install endlesstrax/tap/kura
```

### Installing all tools:
```bash
brew install endlesstrax/tap/endlesstrax-suite
```

Or via a Brewfile:
```ruby
tap "endlesstrax/tap"
brew "kura"
```

## Release Process

This tap uses automated release workflows that:

1. Cross-compile `kura` for both ARM64 and AMD64 architectures
2. Package binaries with required files (LICENSE, README.md)
3. Create GitHub releases with checksums
4. Update the formula with new versions and SHA256 hashes
5. Commit/push changes to this repository

When a semver tag is pushed (e.g., `v0.1.0`), the release workflow will automatically:
- Build binaries for both architectures
- Create GitHub release with assets
- Update Formula/kura.rb with new version and checksums