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

Then register the MCP server with your agent, e.g. Claude Code:

```sh
claude mcp add ghostpane -- ghostpane mcp --profiles ~/.ghostpane/profiles
```

On macOS the app is signed ad hoc, not notarized. The cask clears the download quarantine, so macOS doesn't block the
first launch, also when an MCP client starts it. On Linux, where unprivileged user namespaces are restricted (Ubuntu
23.10 and later), Chromium's sandbox helper needs root ownership: `brew info ghostpane` shows the commands. On Ubuntu
and Debian, the `.deb` from the [GitHub releases](https://github.com/tothadi/ghostpane/releases) sets this up by itself.

## Updates

GhostPane's release workflow updates `Casks/ghostpane.rb` and `Formula/ghostpane.rb` here; don't edit them by hand.
Their templates are in [`packaging/homebrew/`](https://github.com/tothadi/ghostpane/tree/development/packaging/homebrew).
`brew upgrade` brings new versions.
