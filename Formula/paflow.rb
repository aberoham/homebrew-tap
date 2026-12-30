class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.3"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.3/paflow-v0.1.0-rc.3-aarch64-apple-darwin.tar.gz"
      sha256 "be3a32b8dc2c3994334a0c4144065f6154962b5753899f8958851e9dc27b1214"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.3/paflow-v0.1.0-rc.3-x86_64-apple-darwin.tar.gz"
      sha256 "af57f0777cf4151942d956df94e851b5e1f0f049cef2d8a7f01334c1a583e869"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.3/paflow-v0.1.0-rc.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61160c59e885afa006e7cda075442ea693a8fb7d7a67af376d443f6c879d9afd"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.3/paflow-v0.1.0-rc.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bde1806d0609d039dc1421c1739031119398bda1f4ad1b79014a438baddab25a"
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
