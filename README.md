# Homebrew tap for TailDeck

[TailDeck](https://github.com/krishantt/taildeck) connects multiple Tailscale and Headscale networks from the macOS menu bar. Requires Apple silicon and macOS 14 or later.

```sh
# On older Homebrew versions without brew trust, skip the trust command.
brew tap krishantt/tap
brew trust --cask krishantt/tap/taildeck
brew install --cask krishantt/tap/taildeck
open -a TailDeck
```

The package installs a privileged routing helper. The installer is unsigned and the app is not notarized. Review the [installation notes](https://github.com/krishantt/taildeck#install) before proceeding.

Quit TailDeck before upgrading with `brew upgrade --cask krishantt/tap/taildeck`. To remove the app and helper, run `brew uninstall --cask taildeck`. Local credentials and profile data are retained.
