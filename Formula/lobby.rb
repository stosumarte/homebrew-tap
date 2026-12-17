class Lobby < Formula
  desc "Launcher for new terminal tabs: shell, Claude Code and project folders"
  homepage "https://github.com/stosumarte/lobby"
  url "https://github.com/stosumarte/lobby/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "fd7e889ae11b3c1c0e06b7bf472dcf9102088f369cdfd1c0518f03debcb72250"
  license "GPL-3.0-only"

  def install
    bin.install "lobby"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lobby --version").strip
  end
end
