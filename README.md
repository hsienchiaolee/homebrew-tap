# homebrew-tap

Homebrew tap for [`omlx-exporter`](https://github.com/hsienchiaolee/omlx-exporter).

```sh
brew tap hsienchiaolee/tap
brew install omlx-exporter
```

Store the oMLX main API key first (macOS Keychain, auto-detected):

```sh
security add-generic-password -U -a "$USER" -s omlx-exporter -w
```

Run it at login (user LaunchAgent managed by brew):

```sh
brew services start omlx-exporter
curl -s 127.0.0.1:9101/metrics | head
```

Upgrades come from `brew upgrade omlx-exporter`.
