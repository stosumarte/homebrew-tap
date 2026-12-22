class Lobby < Formula
  desc "Launcher for new terminal tabs: shell, Claude Code and project folders"
  homepage "https://github.com/stosumarte/lobby"
  url "https://github.com/stosumarte/lobby/archive/refs/tags/v0.3.4.tar.gz"
  sha256 "9970954def266b47e7e7a5e0ce4b39df910e5f890a64b468937d1a4c20c03b7a"
  license "GPL-3.0-only"

  def install
    bin.install "lobby"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lobby --version").strip
  end
end
