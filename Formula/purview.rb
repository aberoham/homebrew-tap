class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.5.3"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.3/purview-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "e0e46ad3974090e8bb7f59c85b1f2f9f5ec78bc2906ff6a806ce1e185bda909a"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.3/purview-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "735256f92d80b88042602311d8258e74e7ae758e4ec129772fcfbd38a3b3a68d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.3/purview-v0.5.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76fb6432270af4bd0e166b95c75b88dea9376c8c3aaa393fad0ce8771b95a8a3"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.3/purview-v0.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ceb364f5ef08c13aaf502e6faa08653b3d6f524ef8680fdcf191a3651bfe77a9"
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
