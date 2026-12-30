class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.7"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.7/paflow-v0.1.0-rc.7-aarch64-apple-darwin.tar.gz"
      sha256 "1b76cf3cc657ad8035223807fd9ebba7188831e8baf42b3b1873c663da155c01"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.7/paflow-v0.1.0-rc.7-x86_64-apple-darwin.tar.gz"
      sha256 "82973daedc6e0164282c8b1ba7e5eceb70b2621665deecf5aa580c0d449efcc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.7/paflow-v0.1.0-rc.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9393d0f63821df8ca13eb86ed94d8302d66edd4a1b5884546f2a724ea0cb691"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.7/paflow-v0.1.0-rc.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ede9d495aa0f799847c4f654756fba6d3244e6beb346eeac8a8565263e242a69"
    end
  end

  def install
    bin.install "bin/paflow"
  end

  def caveats
    <<~EOS
      paflow needs an app registration in your own Microsoft Entra ID tenant.
      Setup: https://github.com/aberoham/ms-powerautomate-cli/blob/main/docs/auth.md
    EOS
  end

  test do
    assert_match "paflow #{version} ", shell_output("#{bin}/paflow version")
    assert_match "Power Automate", shell_output("#{bin}/paflow --help")
  end
end
