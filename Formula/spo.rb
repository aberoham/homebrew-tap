class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.4"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.4/spo-v0.1.0-rc.4-aarch64-apple-darwin.tar.gz"
      sha256 "be02271fab41526570ab45d40f9c87849f23c070a3e1d5c9b909962e7d2ad957"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.4/spo-v0.1.0-rc.4-x86_64-apple-darwin.tar.gz"
      sha256 "c27d698510bcaf3247f0c908766b510d6c27946452bb3ed9b526113b76bdc58c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.4/spo-v0.1.0-rc.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f4f2f2f4e7708901ff836d61a27bc9e4f1c6888607c2e157c36e882a15f37fb"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.4/spo-v0.1.0-rc.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f88ed99274b695e8a819b93d56eb1c96addccc84c298c04cbdf6138bcd7d511b"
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
