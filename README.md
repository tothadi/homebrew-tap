# homebrew-tap

Homebrew tap for [GhostPane](https://github.com/tothadi/ghostpane), a web browser built for AI agents: a real
Chromium engine, MCP tools, a live view and user takeover.

## Install

macOS (Apple Silicon):

```sh
brew install --cask tothadi/tap/ghostpane
```

Linux (x86_64):

```sh
brew install tothadi/tap/ghostpane
```

Then start GhostPane's background service (a launchd agent on macOS, a systemd user unit on Linux), so your agents
share one browser and its logins, each with its own tabs:

```sh
ghostpane service install
```

In Claude Code, the GhostPane plugin connects to it and adds a skill for using the browser:

```text
/plugin install ghostpane --marketplace tothadi/ghostpane
```

Other MCP clients run `ghostpane mcp --shared` over stdio, e.g. `claude mcp add ghostpane -- ghostpane mcp --shared`.

On macOS the app is signed ad hoc, not notarized. The cask clears the download quarantine, so macOS doesn't block the
first launch, also when an MCP client starts it. On Linux, where unprivileged user namespaces are restricted (Ubuntu
23.10 and later), Chromium's sandbox helper needs root ownership: `brew info ghostpane` shows the commands. On Ubuntu
and Debian, the `.deb` from the [GitHub releases](https://github.com/tothadi/ghostpane/releases) sets this up by itself.

## Updates

```sh
brew upgrade --cask ghostpane   # macOS
brew upgrade ghostpane          # Linux
```

The tap has a cask (macOS) and a formula (Linux) of the same name. Without `--cask`, Homebrew picks the formula,
which doesn't install on macOS. Homebrew 7 loads recipes only from taps you trust: installing by the full name
(`tothadi/tap/ghostpane`) trusts that recipe. If an upgrade stops with "Refusing to load ... from untrusted tap", run
`brew trust tothadi/tap` once.

The background service restarts on the new version by itself. Before `brew uninstall`, remove the service with
`ghostpane service uninstall` (`brew uninstall --zap` also deletes its data).

GhostPane's release workflow updates `Casks/ghostpane.rb` and `Formula/ghostpane.rb` here; don't edit them by hand.
Their templates are in [`packaging/homebrew/`](https://github.com/tothadi/ghostpane/tree/development/packaging/homebrew).
