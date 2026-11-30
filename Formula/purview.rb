class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.5.2"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.2/purview-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "9987c6e8846b6111aeaca2278cb3c2c2007b173b90548806d21696aafa48c07e"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.2/purview-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "0763da49e57cc581954b329ebbf44098f067e82c0fa9fd1cb20e576cf8ced936"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.2/purview-v0.5.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb42f93dccf92f13b621b70bb84a92388d0b054d6e9d9a83f02fdb5074d91090"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.2/purview-v0.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b665023c6171bd24be032869f3a023e17656dbc9be9dd9714984a419b5de1aa"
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
