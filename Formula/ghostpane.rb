class Ghostpane < Formula
  desc "Web browser built for AI agents"
  homepage "https://github.com/tothadi/ghostpane"
  url "https://github.com/tothadi/ghostpane/releases/download/v0.1.0/ghostpane-0.1.0-linux-x86_64.tar.gz"
  version "0.1.0"
  sha256 "acb8c9d58ed7c80464b725c713a975c4cc88da95519958e5d8f03c53a141cbc9"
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
    EOS
  end

  test do
    assert_match "usage: ghostpane", shell_output("#{bin}/ghostpane --help 2>&1", 2)
  end
end
