# homebrew-tap

Homebrew formulae for [vasyakrg](https://github.com/vasyakrg) tools.

```sh
brew tap vasyakrg/tap

brew install tfw        # traefik-forwarder client
brew install helm-tui   # Helm repositories TUI
```

## tfw

[Tunnel local ports through Traefik](https://github.com/vasyakrg/traefik-forwarder):
`tfw 3000` publishes `localhost:3000` as `https://<name>.<domain>`.

```sh
brew install vasyakrg/tap/tfw
tfw --version
brew upgrade tfw
```

Supported: macOS arm64/amd64, Linux arm64/amd64.

## helm-tui

[Terminal UI for browsing and managing Helm repositories](https://github.com/vasyakrg/helm-tui).
