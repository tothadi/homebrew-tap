class Ghostpane < Formula
  desc "Web browser built for AI agents"
  homepage "https://github.com/tothadi/ghostpane"
  url "https://github.com/tothadi/ghostpane/releases/download/v0.2.4/ghostpane-0.2.4-linux-x86_64.tar.gz"
  version "0.2.4"
  sha256 "f44a45d17674181c7ca8770677544ed7795b6a9e31d52e27242d744cbd61f077"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    # The binary finds libcef.so and the CEF resources beside itself (rpath $ORIGIN).
    libexec.install Dir["*"]
    bin.install_symlink libexec/"ghostpane"
  end

  def caveats
    <<~EOS
      Chromium's sandbox needs unprivileged user namespaces. Where they are restricted (Ubuntu 23.10 and later),
      GhostPane stops at start until its SUID helper is root-owned:
        sudo chown root:root #{opt_libexec}/chrome-sandbox
        sudo chmod 4755 #{opt_libexec}/chrome-sandbox
      On Ubuntu and Debian, the .deb from the GitHub release sets this up by itself.

      To share one browser between agents, run it as a background service (a systemd user unit, restarted after
      upgrades):
        ghostpane service install
        claude mcp add ghostpane -- ghostpane mcp --shared
      Before uninstalling GhostPane, remove the service: ghostpane service uninstall
    EOS
  end

  test do
    assert_equal "ghostpane #{version}", shell_output("#{bin}/ghostpane --version").strip
  end
end
