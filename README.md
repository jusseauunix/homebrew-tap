# Homebrew tap for Gemini Patcher

Gemini Patcher 1.1.0 builds locally on Apple Silicon Macs with macOS 15 or newer. Xcode Command Line Tools are required; Homebrew installs Python 3.14. A previous Antigravity patch or local DNS relay is not required.

```sh
brew install jusseauunix/tap/gemini-patcher
gemini-patcher
```

To upgrade:

```sh
brew update
brew upgrade jusseauunix/tap/gemini-patcher
```

Installation does not change networking. Apply the patch separately in the app, then restart Gemini and Antigravity and verify a model reply without VPN.

Commands: `gemini-patcher status`, `gemini-patcher apply`, `gemini-patcher undo`. Apply/undo request administrator authorization. Unknown or changed settings are preserved. Local status checks configuration; the external bypass endpoint can become unavailable.

[Source and instructions](https://github.com/jusseauunix/gemini-patcher) · [Releases](https://github.com/jusseauunix/gemini-patcher/releases)
