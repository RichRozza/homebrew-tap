# Homebrew Tap for Musou

Official Homebrew tap for [Musou for Mac](https://musouapp.com) (`4.0 MB` native Swift and 120 Hz Metal window focus, video isolation, and pure `#000000` display blackout app for Apple silicon Macs).

## Install

```zsh
brew tap RichRozza/tap
brew install --cask musou
```

This installs both:
- `/Applications/Musou.app`
- `oledctl` CLI symlinked into your Homebrew `PATH` (`oledctl status`, `oledctl news "Build finished"`, `oledctl claude`, etc.)

## Update & Uninstall

Musou includes a native SHA-256 verified in-app self-updater (`Settings > More > Updates`). You can also upgrade or cleanly remove everything via Homebrew:

```zsh
brew upgrade --cask musou
brew uninstall --cask --zap musou
```

## Requirements & Signing Note

- **System:** macOS 14.2 (Sonoma) or later on Apple silicon (`M1` or later).
- **Pricing:** 7-day full free trial (no account or card), then `$0` free forever on 1 screen, with one-time licenses (zero subscriptions) at https://musouapp.com.
- **Local Signing Notice:** Musou `1.2.0` is currently locally signed under **Ilveri LLC** while Apple organization notarization clears. First-launch steps and SHA-256 verification live at https://musouapp.com/install.
