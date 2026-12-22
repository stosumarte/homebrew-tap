class Intercom < Formula
  desc "Tab bar and window menu for tmux, made for touch screens"
  homepage "https://github.com/stosumarte/intercom"
  url "https://github.com/stosumarte/intercom/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "a91d984de50ffb76568380f6d325c4f838925f78b4083e1bf459b0053233bd41"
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
