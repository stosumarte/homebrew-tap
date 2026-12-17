class Lobby < Formula
  desc "Launcher for new terminal tabs: shell, Claude Code and project folders"
  homepage "https://github.com/stosumarte/lobby"
  url "https://github.com/stosumarte/lobby/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "e1f305dd9f2900af7a14750474baaa5ebb9b1b582a7621241dc68b70d591579e"
  license "GPL-3.0-only"

  def install
    bin.install "lobby"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lobby --version").strip
  end
end
