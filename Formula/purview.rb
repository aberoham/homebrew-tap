class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.12.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.1/purview-v0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "be1c9ce7e4d7df192522d97ce4bb3468ee2bdca36ca4a96faf54f56ef11dabe7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.1/purview-v0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "ce0f666122281b2a36cde2821bc14a5bf74981c23df6383ff087211e3d426da2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.1/purview-v0.12.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3842d70768a6f3c8d01f6e53f70dd9221055e1e38d8ec7d300d0ce3007acd579"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.1/purview-v0.12.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d57f35b190c1885fc630e4bf83381e83dc86ce0bb716fbd498316686e24f0124"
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
