class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.20"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.20/spo-v0.1.0-rc.20-aarch64-apple-darwin.tar.gz"
      sha256 "773f8ac3dd004a4c700a077fcc8f53034f2c0da1ec2cdf93922d241b4c7bf1df"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.20/spo-v0.1.0-rc.20-x86_64-apple-darwin.tar.gz"
      sha256 "47ee728249e72c3adf61add7dc7928d891e023b3dd56e574ea3e9ef529b409c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.20/spo-v0.1.0-rc.20-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3eb998b2ba202df5d8b2bac4acfcaa3c446ae74440494e90bb58aa7b53e822a5"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.20/spo-v0.1.0-rc.20-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebceffd3f01276dde593656ff8b774ce696e3d02b9b2e2d0a35a177bbb4447f3"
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
