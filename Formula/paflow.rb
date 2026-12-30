class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.2.0/paflow-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "142e5f0dce1b0cc94269b4884dc595032b934089503ab26a3ccf4b56696e7850"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.2.0/paflow-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef4d8989f970553191a75ec5a3a233a38576f2a12756faeaa69a26012cfc645c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.2.0/paflow-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64be08669e8e3ba029cd8cbc3db9ed2852354e7a96e925b1225d53791a6ea5d4"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.2.0/paflow-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "caa5d0fb979a6a0970c07940d0e05cb54f175ecf5135bd99e3b8f1b72c669186"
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
