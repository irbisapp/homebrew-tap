# Irbis for Homebrew

Install [Irbis](https://noktoterm.xyz), the terminal where anything you point at becomes its own coding agent:

```sh
brew install --cask nokto-app/tap/irbis
```

It needs an Apple Silicon Mac with macOS 14 or later.

Irbis is not signed with an Apple Developer account yet, so macOS blocks it the first time. Open it once, then go to System Settings, Privacy & Security, and press **Open Anyway**.

Irbis updates itself. To remove it: `brew uninstall --cask irbis`. Add `--zap` to delete its data too.

The app and its code: [nokto-app/irbis](https://github.com/nokto-app/irbis)
