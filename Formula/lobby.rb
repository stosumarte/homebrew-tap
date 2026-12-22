class Lobby < Formula
  desc "Launcher for new terminal tabs: shell, Claude Code and project folders"
  homepage "https://github.com/stosumarte/lobby"
  url "https://github.com/stosumarte/lobby/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "5867b418dff887b544a587b486788bead1d8591a1a8b47d64ec85200dfc69d12"
  license "GPL-3.0-only"

  def install
    bin.install "lobby"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lobby --version").strip
  end
end
