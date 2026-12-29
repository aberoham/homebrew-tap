class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.2"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.2/paflow-v0.1.0-rc.2-aarch64-apple-darwin.tar.gz"
      sha256 "21384429c73f6ccbaece1b22fc4a5adfddfde8cbef58ed2d3a33ae18ae59f018"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.2/paflow-v0.1.0-rc.2-x86_64-apple-darwin.tar.gz"
      sha256 "d830d1167618fbd28ab2a7ec038b5725a840ea9422da9b6851d80cb1ed462990"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.2/paflow-v0.1.0-rc.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "098f6423bf785245cc618b809b92db80913a189ea4deac767750b5fbc973e2e9"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.2/paflow-v0.1.0-rc.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54cd2942a5a4e8e30c3c56625d9e2ef6f78661c7173369fb43798ab938367b8f"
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
