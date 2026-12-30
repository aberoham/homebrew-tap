class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.8"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.8/paflow-v0.1.0-rc.8-aarch64-apple-darwin.tar.gz"
      sha256 "c64422c1e4aae193fb5b38b22cf6c992b7a7dc772ba94e502a0b6233849bc2d7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.8/paflow-v0.1.0-rc.8-x86_64-apple-darwin.tar.gz"
      sha256 "828bafc4bed6d6c9c4d3d4aa7da447d72586792be2a3dc32286fb2f5e58107ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.8/paflow-v0.1.0-rc.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "77ea59cc0d1eca1bc4c8727921c46f2db5cd15262d123283354010bec334ada9"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.8/paflow-v0.1.0-rc.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "96f35226d490bc7254fb85c95320902a13f6ab5676df58073d93f41d1314ba54"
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
