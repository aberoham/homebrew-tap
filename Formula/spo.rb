class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.7"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.7/spo-v0.1.0-rc.7-aarch64-apple-darwin.tar.gz"
      sha256 "2ca5b2a266e0f82a107bd469c52a6f17a186b713bbfe4a6f02e25ac0b4437a19"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.7/spo-v0.1.0-rc.7-x86_64-apple-darwin.tar.gz"
      sha256 "1bacff73c1a3bda66bec4b988336a4c9585d902394e2ef1424bcadfe3486998d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.7/spo-v0.1.0-rc.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c46d495aa2fd3191fc54d697803d395e4231280432ab10d0d61a8fc8f0e6267"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.7/spo-v0.1.0-rc.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d41618e59ba12d0f4883d278079e2039e955c63c0f9941cf02e0c444a23906f"
    end
  end

  def install
    bin.install "bin/spo"
    # Releases up to 0.1.0-rc.3 hold documents in place of the manual page.
    if File.exist?("share/man/man1/spo.1")
      man1.install "share/man/man1/spo.1"
    else
      doc.install Dir["share/doc/spo/*"]
    end
  end

  def caveats
    <<~EOS
      spo needs an app registration in your own Microsoft Entra ID tenant.
      Setup: https://github.com/aberoham/ms-spo-cli/blob/main/docs/auth.md
    EOS
  end

  test do
    assert_match "spo #{version} ", shell_output("#{bin}/spo version")
    assert_match "SharePoint Online", shell_output("#{bin}/spo --help")
  end
end
