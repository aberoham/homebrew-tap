class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.3"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.3/spo-v0.1.0-rc.3-aarch64-apple-darwin.tar.gz"
      sha256 "d2638c935e7bf0d9f3ce73218d972bca648eb8bb1b292e716dc1ee4363e2e24c"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.3/spo-v0.1.0-rc.3-x86_64-apple-darwin.tar.gz"
      sha256 "244c6cbd895a335d3cfcd2a3b460e1c6896ca49001bd59374fd74f1240f180a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.3/spo-v0.1.0-rc.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d122f12ab7d30ba14daa4f4d18b4fd423df2bbea97ec865cab6deb9d6715c7b"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.3/spo-v0.1.0-rc.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc26ca2b656c3ee21c519c892390f13a9ccaf36fed624e74ea6f91a7c49b307a"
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
