## Summary

<!-- Describe what this PR changes and why. -->

## Trade-offs & Compatibility

<!-- Note formula updates, SHA256 changes, macOS compatibility, or workflow impacts. -->

## Verification

<!-- Paste exact verification commands run and their real observed output. -->

- [ ] `ruby -c` passes for all `Formula/*.rb` and `Casks/*.rb` files
- [ ] `brew style --except-cops FormulaAudit/ComponentsOrder "$(brew --repository)/Library/Taps/endlesstrax/homebrew-tap"/Formula/*.rb` passes (include `Casks/*.rb` when present)
- [ ] `brew audit --tap=endlesstrax/tap --strict --arch=all --except=version` passes
- [ ] `brew install` and `brew test` pass for affected formulae
- [ ] Markdown lint (`markdownlint-cli2`) passes for `**/*.md` and `.github/**/*.md`

## Checklist

- [ ] Commits are signed (`git commit -S`) where applicable and follow Conventional Commits
- [ ] Changes stay scoped to the task without unrelated refactors
- [ ] Relevant documentation updated
