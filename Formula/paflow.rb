class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.6"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.6/paflow-v0.1.0-rc.6-aarch64-apple-darwin.tar.gz"
      sha256 "99335cbf06eb5d7aa8fab422d2ebda7f7ee5561f90958f7c4ac804d77af561c6"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.6/paflow-v0.1.0-rc.6-x86_64-apple-darwin.tar.gz"
      sha256 "87592fcba95692fc74def0c9e3f18c48785c4f85e751491f48fb18bc71ce7909"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.6/paflow-v0.1.0-rc.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "947e0e973cb0d2a93575043b999d864c164979d22452fa1d8c7184646e4c8cb7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.6/paflow-v0.1.0-rc.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0c216bf4270e54b2f9824c5658fc99f9550920b38582105b13244f2cad2fd7f"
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
