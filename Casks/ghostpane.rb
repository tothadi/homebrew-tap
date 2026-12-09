cask "ghostpane" do
  version "0.3.0"
  sha256 "250340038921ef274d1020963ba9dbfac00becb315b5cec83a0e175cd4e9242d"

  url "https://github.com/tothadi/ghostpane/releases/download/v#{version}/ghostpane-#{version}-macos-arm64.zip"
  name "GhostPane"
  desc "Web browser built for AI agents"
  homepage "https://github.com/tothadi/ghostpane"

  # Apple Silicon only: no Intel build is released.
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "GhostPane.app"
  binary "#{appdir}/GhostPane.app/Contents/MacOS/ghostpane"

  # The app is signed ad hoc, not notarized: clearing the download quarantine keeps macOS from blocking the first
  # launch, also when an MCP client (not Finder) starts it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/GhostPane.app"],
        writable_paths: ["GhostPane.app"],
        writable_base:  :appdir
  end

  # `ghostpane service install` (a launchd agent) restarts itself when an upgrade replaces the binary. It is not
  # removed by `uninstall launchctl:`, which Homebrew also runs on upgrades and would drop the user's service.
  zap launchctl: "io.github.tothadi.ghostpane",
      trash:     [
        "~/Library/Application Support/GhostPane",
        "~/Library/Logs/GhostPane",
      ]

  caveats <<~EOS
    To share one browser between agents, run it as a background service:
      ghostpane service install
      claude mcp add ghostpane -- ghostpane mcp --shared
    Before uninstalling GhostPane, remove the service: ghostpane service uninstall
  EOS
end
