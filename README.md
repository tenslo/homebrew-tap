# Tenslo apps for Homebrew

[Tenslo Code](https://tenslo.com/code) is a free desktop app for running coding agents side by side, each on its own git worktree. This tap installs the Mac version.

```sh
brew tap tenslo/tap
brew trust --cask tenslo/tap/tenslo-code
brew install --cask tenslo/tap/tenslo-code
```

Recent versions of Homebrew ask you to trust a package from outside its own catalogue; the second line does that for this app only.

You need a Mac with Apple silicon and macOS 13 or later. The app updates itself after that.

To remove the app and keep your data:

```sh
brew uninstall --cask tenslo-code
```

Add `--zap` to delete its data as well: settings, sign-ins and saved sessions.

The download is the signed build from [tenslo-code-releases](https://github.com/tenslo/tenslo-code-releases/releases). Versions for Windows and Linux are there too.
