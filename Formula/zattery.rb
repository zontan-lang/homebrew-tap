class Zattery < Formula
  desc "Charge limiter for Apple silicon MacBooks, written in Zontan"
  homepage "https://github.com/zontan-lang/zattery"
  url "https://github.com/zontan-lang/zattery/releases/download/v0.2.0/zattery-0.2.0-macos-arm64.tar.gz"
  sha256 "33e32fb84e13b82b4328ad0932925a068fa4a234977c3721e4562201cc883a49"
  license "Apache-2.0" => { with: "LLVM-exception" }

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "zattery", "zattery-helper", "zattery-menu", "zattery-setup"
  end

  def caveats
    <<~EOS
      The helper runs as root, so it is installed by a second step:
        sudo zattery-setup install
      Run it again after each `brew upgrade zattery`.

      The menu bar item does not start at login. Start it from your own account, after each login:
        nohup "$(brew --prefix)/bin/zattery-menu" >/dev/null 2>&1 &
      `zattery full` brings the band back only while the menu runs.

      To remove Zattery, keep this order, so no band stays in the firmware:
        sudo zattery-setup remove
        brew uninstall zattery
    EOS
  end

  test do
    assert_match "the upper bound is 50 to 100", shell_output("#{bin}/zattery hold 200 2>&1", 2)
  end
end
