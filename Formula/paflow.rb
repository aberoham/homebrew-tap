class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.9"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.9/paflow-v0.1.0-rc.9-aarch64-apple-darwin.tar.gz"
      sha256 "0b8db685f0321a2ada5b6cfdcc9ef3bf663a54cab4bcaefaf223abf9bde5d9bf"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.9/paflow-v0.1.0-rc.9-x86_64-apple-darwin.tar.gz"
      sha256 "0ef2fcce850907ffc1c73c0aca94e624bfbd179479ae07c9fbe7f46c61c19832"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.9/paflow-v0.1.0-rc.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ae6120bbeac3ea33677907cb62edf8e0381430f18d6d7b8753dfadcf2f144c2"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.9/paflow-v0.1.0-rc.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ffac215d2f99a7733270734ccc804b3f89c63ce2588ab98cc5d53aa4eef15807"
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
