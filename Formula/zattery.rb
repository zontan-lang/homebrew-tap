class Zattery < Formula
  desc "Charge limiter for Apple silicon MacBooks, written in Zontan"
  homepage "https://github.com/zontan-lang/zattery"
  url "https://github.com/zontan-lang/zattery/releases/download/v0.1.0/zattery-0.1.0-macos-arm64.tar.gz"
  sha256 "754c57ceee66236a531b823c1e052940759ba8c545667b3d34c22406edb87eba"
  license "Apache-2.0 WITH LLVM-exception"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "zattery", "zattery-helper", "zattery-setup"
  end

  def caveats
    <<~EOS
      The helper runs as root, so it is installed by a second step:
        sudo zattery-setup install
      Run it again after each `brew upgrade zattery`.

      To remove Zattery, keep this order, so no band stays in the firmware:
        sudo zattery-setup remove
        brew uninstall zattery
    EOS
  end

  test do
    assert_match "the upper bound is 50 to 100", shell_output("#{bin}/zattery hold 200 2>&1", 2)
  end
end
