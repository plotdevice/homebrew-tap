# PlotDevice Homebrew Tap

Install the [PlotDevice](https://plotdevice.io) app with:

```sh
brew install plotdevice/tap/plotdevice
```

This puts `PlotDevice.app` in `/Applications` and adds a symlink to its `plotdevice` command line tool in `/opt/homebrew/bin`. The app auto-updates, so `brew upgrade` won't touch it unless you pass `--greedy`.

The cask is updated automatically whenever a new release of [plotdevice/plotdevice](https://github.com/plotdevice/plotdevice/releases) is published.
