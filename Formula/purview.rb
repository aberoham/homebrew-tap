class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.7.2"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.2/purview-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "0bdb0ee952a363a3762a8799505bf5ed922e8d4dd78679d3213510fd7f792f12"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.2/purview-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "cdf2a6dd914ae72bef04f1ad89629059b8131cbbe8b0677c09c03872c5ba6b79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.2/purview-v0.7.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e0ee1482a0f2eed4c881a8c1700f55841bea0392a3c35b636d1b30c25e1833e"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.2/purview-v0.7.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10c65e5fb7609d31aadfc7f892eda314aefa2773b32c450c1466266c17d17c8d"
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
