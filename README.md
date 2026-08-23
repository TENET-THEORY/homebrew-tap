# TENET-THEORY homebrew-tap

Homebrew tap for TENET-THEORY tools.

## Install

```bash
brew install tenet-theory/tap/kitten
```

## Updating the kitten formula

After cutting a new `kitten` release (`git tag vX.Y.Z && git push origin vX.Y.Z` in the
[kitten repo](https://github.com/TENET-THEORY/kitten), which builds and attaches
`kitten-X.Y.Z.tar` via CI):

1. Update `url` and `sha256` in `Formula/kitten.rb` (sha256 of the release asset —
   `shasum -a 256 kitten-X.Y.Z.tar`, or trust the `digest` field on the GitHub
   release asset).
2. Commit and push.
