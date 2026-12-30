class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.24"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.24/spo-v0.1.0-rc.24-aarch64-apple-darwin.tar.gz"
      sha256 "afd53443f1db10f1e54eb543917bf738e9e739121f5589d975a771b0ad7589fa"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.24/spo-v0.1.0-rc.24-x86_64-apple-darwin.tar.gz"
      sha256 "a877e9b327bab5f18974148aff3191358bc34223122f220d139dbf53451000ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.24/spo-v0.1.0-rc.24-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7540fed8b19518e43d14a797a6fb41affc1a2238ed732a17d0bf180d088c9dc7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.24/spo-v0.1.0-rc.24-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a90ca8c9cf4333009d30a30f98903149285842d6e7829db59662faca386c755b"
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
