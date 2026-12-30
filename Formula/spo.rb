class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.22"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.22/spo-v0.1.0-rc.22-aarch64-apple-darwin.tar.gz"
      sha256 "2a862da97d4862f71e820e7dc77e31eae7ca57725485df72817dd371fe96bec0"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.22/spo-v0.1.0-rc.22-x86_64-apple-darwin.tar.gz"
      sha256 "13df0a79f12657e89554e1b0fc2e9946c5ee6fddf98734c37372faf4f8841cc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.22/spo-v0.1.0-rc.22-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d3e30a21d244f36763de761471a0e8cf4274e128b4a4f63290f57dd59cc2c28f"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.22/spo-v0.1.0-rc.22-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aa621adca6f4afcba3495bf73a04d158f3e8b4c2d683c17e3568e8b6d02c23c5"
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
