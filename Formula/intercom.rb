class Intercom < Formula
  desc "Tab bar and window menu for tmux, made for touch screens"
  homepage "https://github.com/stosumarte/intercom"
  url "https://github.com/stosumarte/intercom/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "65de3c84d33de6ff7f22b09092082baa14ff18618ff567003ccd1034c6a8c334"
  license "GPL-3.0-only"

  depends_on "tmux"

  def install
    pkgshare.install "intercom", *Dir["*.conf", "themes"]
    bin.install_symlink pkgshare/"intercom"
  end

  def caveats
    <<~EOS
      Add this line to ~/.tmux.conf:
        source-file #{opt_pkgshare}/tmux.conf
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/intercom --version").strip
    system bin/"intercom", "--check"
  end
end
