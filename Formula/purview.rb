class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.5.4"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.4/purview-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "60b291bd7cd4f69e5780defc1918fba02916f428702a82ee4cebaa6dfd3e2067"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.4/purview-v0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "82c1170e311f4785712aa6610996d3353e370844602578431de0672b3e7e11da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.4/purview-v0.5.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c127895bc43368869de46341a8e459fae6a16c7de4b17c88c3ee659dd0c16beb"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.4/purview-v0.5.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "94637156b52a874a95ea1591cb43d6d4a285e47472970902cc40dfb3a6da8f81"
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
