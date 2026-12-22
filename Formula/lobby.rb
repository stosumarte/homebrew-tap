class Lobby < Formula
  desc "Launcher for new terminal tabs: shell, Claude Code and project folders"
  homepage "https://github.com/stosumarte/lobby"
  url "https://github.com/stosumarte/lobby/archive/refs/tags/v0.3.5.tar.gz"
  sha256 "862b504a7565ad8eec5e7a86ac82f53ab0cfb5e4837faf16ac25add70c91d71b"
  license "GPL-3.0-only"

  def install
    bin.install "lobby"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lobby --version").strip
  end
end
