class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.1/purview-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "5afed00f4d46d03637f0334a3b02be80e3c424937d96b1c08a43837ff3709ad0"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.1/purview-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "b5c4b23e42d033b86f26ad22e5d997304d368c90b486d4f9a95394d3a065cda3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.1/purview-v0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c644e4b925a7f1beb9fbfa45b32fdbd2ced8d5d8c5a7d94b88e1f3c4329fcfec"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.1/purview-v0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e8572e1444f03bdb73ae76f56c7a9e4311bd5f5f67954fa531e7ff77f059928"
    end
  end

  def install
    bin.install "bin/purview"
    doc.install Dir["share/doc/purview/*"]
    # Archives from v0.5.3 carry the manual page; earlier ones do not.
    man1.install "share/man/man1/purview.1" if File.exist?("share/man/man1/purview.1")
  end

  def caveats
    <<~EOS
      purview needs an app registration in your own Microsoft Entra ID tenant
      and a Microsoft Purview eDiscovery role.
      Setup: #{doc}/README.md
    EOS
  end

  test do
    assert_match "purview #{version} ", shell_output("#{bin}/purview version")
    assert_match "Microsoft Purview eDiscovery", shell_output("#{bin}/purview --help")
  end
end
