class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.10"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.10/paflow-v0.1.0-rc.10-aarch64-apple-darwin.tar.gz"
      sha256 "06f514694de223e7cac06fa61a79273c87bfc22d50a34c96ca026dbdc3672af7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.10/paflow-v0.1.0-rc.10-x86_64-apple-darwin.tar.gz"
      sha256 "1771c6e4edb1f2beed41d46c98bc7f753ca2c802acd40a55bfd48fff9bd5da6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.10/paflow-v0.1.0-rc.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11cf6360879ce9ce2a06d4e1f83c812fa647f4fa7e6a7074898e715d50c6e325"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.10/paflow-v0.1.0-rc.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f94eacf0b5abc216100e40b24a0f040a7301ce06c0ee1a375bacc53486f49d8"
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
