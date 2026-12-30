class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.3.0/spo-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d145df3bd8b52b7dc0bd8f1b70a0ed21375d13a03abc1c741ea28bb0f899a5be"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.3.0/spo-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "76f8f6b0f2b6fa240cac1bb91e72dc8a707937b98d8976e58a39bad753b4ed92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.3.0/spo-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f06e0acec168ad573068acab17d64b40150a79d6d700ea538d58379cb1ad967"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.3.0/spo-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a49997a7870977c30f0febfe9340256a48aedc7b9559005525e7c993de77b9b"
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
