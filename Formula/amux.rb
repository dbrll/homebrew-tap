class Amux < Formula
  desc "No-nonsense agent multiplexer for macOS"
  homepage "https://github.com/dbrll/amux"
  url "https://github.com/dbrll/amux/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "31e37547bed7c3e884347a680a1edcdb71a2583f51a1a44e41f6becee6cdd5db"
  license "MIT"

  depends_on macos: :ventura
  depends_on "neurosnap/tap/zmx"

  # Swift 6, from Xcode or the Command Line Tools.
  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "amux"
    bin.install ".build/release/amux"
  end

  def caveats
    <<~EOS
      Run amux in a terminal tab: it sets up its background service on first launch.
      Before brew uninstall amux, run: amux uninstall
    EOS
  end

  test do
    assert_match "amux #{version}", shell_output("AMUX_SUPPORT_DIR=#{testpath} #{bin}/amux version")
  end
end
