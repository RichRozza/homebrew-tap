# Homebrew Tap for Musou

Official Homebrew tap for [Musou for Mac](https://musouapp.com) (`2.6 MB` Apple-notarized native Swift and Metal window focus, video isolation, and pure `#000000` display blackout app for Apple silicon Macs).

- **Releases, Bug Reports & Feature Requests:** [RichRozza/musou](https://github.com/RichRozza/musou)
- **Visual Walkthrough:** [musouapp.com/press](https://musouapp.com/press)

## Install

```zsh
brew tap RichRozza/tap
brew install --cask musou
```

This installs both:
- `/Applications/Musou.app`
- `oledctl` CLI symlinked into your Homebrew `PATH`

## Update & Uninstall

Musou includes a native SHA-256 verified in-app self-updater (`Settings > More > Updates`). You can also upgrade or cleanly remove everything via Homebrew:

```zsh
brew upgrade --cask musou
brew uninstall --cask --zap musou
```

## Requirements

- **System:** `macOS 14.2` (Sonoma) or later on Apple silicon (`M1` or later).
- **Signing:** Signed and Apple-notarized (`Musou 1.4.2`, zero Gatekeeper workarounds). SHA-256 verification lives at [musouapp.com/install](https://musouapp.com/install).
- **Pricing:** Free Forever on 1 screen (`$0`) + 7-day full multi-screen trial (no account or card), with one-time lifetime licenses (zero subscriptions) at [musouapp.com](https://musouapp.com).
