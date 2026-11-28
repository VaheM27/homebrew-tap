# Homebrew tap for Kadr

[Kadr](https://vahem27.github.io/kadr-app/) is a free menu-bar screen recorder for macOS.

```bash
brew tap vahem27/tap
brew trust vahem27/tap
brew install --cask kadr
```

`brew trust` is needed once: Homebrew asks you to trust third-party taps before using them.

Kadr updates itself; `brew upgrade --cask kadr` works too.
