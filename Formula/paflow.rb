class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.4"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.4/paflow-v0.1.0-rc.4-aarch64-apple-darwin.tar.gz"
      sha256 "018f66344def61c2f7031f35c0ca5d11d5c04c94b369229503af6dcd5aa360f2"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.4/paflow-v0.1.0-rc.4-x86_64-apple-darwin.tar.gz"
      sha256 "d84fefd53603b5eab4e12427365cd34cc98f9b280ddd418bfce770d6f214b9bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.4/paflow-v0.1.0-rc.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3ab7749545ca5776fa6d45a53fb25ba5f04d2aa96d8b843917470a7f2e2682a"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.4/paflow-v0.1.0-rc.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c39a402a961e6f9458b59fb475b91c02f1ee0702ec9dbb5d0c99841d7adf796e"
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
