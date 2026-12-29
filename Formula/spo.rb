class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.11"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.11/spo-v0.1.0-rc.11-aarch64-apple-darwin.tar.gz"
      sha256 "c33521806fef0cfbbdeee0ad5f4992a4f270ffe1c6f69f40bef7f77af4aeabd8"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.11/spo-v0.1.0-rc.11-x86_64-apple-darwin.tar.gz"
      sha256 "9b485eff82b5e376fca81b1c143cd274b9b4555ea13bb4884d8a2af1d881fc37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.11/spo-v0.1.0-rc.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e09dd5265933c829b7063ec6e15d5e473c06bac4749079d6e06e2395350eb0b"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.11/spo-v0.1.0-rc.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8731c6d7fa5bcdba30657e862a0c5426992e2565629b19f67c1cbc2f188a1e76"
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
