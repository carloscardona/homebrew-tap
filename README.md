# carloscardona/tap

Homebrew casks for [Chief](https://github.com/carloscardona/chief), your AI chief of staff on your Mac.

```sh
brew install --cask carloscardona/tap/chief
```

Chief needs a Mac with Apple silicon and macOS 13 (Ventura) or later. The cask installs the same
signed and notarized `Chief-X.Y.Z.dmg` that's on Chief's
[releases page](https://github.com/carloscardona/chief/releases).

- **Update:** `brew upgrade --cask chief` (Chief also tells you in the app when there's a new version).
- **Remove the app:** `brew uninstall --cask chief`. Your chats, projects and settings in `~/.chief` stay.
- **Remove everything:** `brew uninstall --cask --zap chief` also moves `~/.chief`, `~/.chief-backups`
  and the app's preferences and caches to the Trash. Chief's own **Settings › General › Reset Chief**
  does the same from inside the app, and can save a takeaway of your work first.

The cask is bumped after each Chief release with `scripts/bump-cask.sh` in the Chief repository.
