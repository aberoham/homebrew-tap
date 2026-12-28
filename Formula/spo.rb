class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.1/spo-v0.1.0-rc.1-aarch64-apple-darwin.tar.gz"
      sha256 "5067b91616fa5929acbe6f0804f005fdcc121997506540192e71c92526a885bb"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.1/spo-v0.1.0-rc.1-x86_64-apple-darwin.tar.gz"
      sha256 "022a64b0fb75cbaf45ec57d07d1e515f264ef993e3324f363d2fd7cbaeeb21d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.1/spo-v0.1.0-rc.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3cad98f24bd28c36733a69f3c1b2324115b15a1fa46d51d947ca1bc68528716"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.1/spo-v0.1.0-rc.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a5d1bcc7e125b37fa3780751d002d8783bd626041077c47d1c52b472e0afe05"
    end
  end

  def install
    bin.install "bin/spo"
    doc.install Dir["share/doc/spo/*"]
  end

  def caveats
    <<~EOS
      spo needs an app registration in your own Microsoft Entra ID tenant.
      Setup: #{doc}/docs/auth.md
    EOS
  end

  test do
    assert_match "spo #{version} ", shell_output("#{bin}/spo version")
    assert_match "SharePoint Online", shell_output("#{bin}/spo --help")
  end
end
