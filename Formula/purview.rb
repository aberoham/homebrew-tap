class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.1/purview-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "d0983748d440d85846251a2388a70ac8045dcbbb72554e3697e1acf15aa96969"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.1/purview-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "4bddff4f6374072716252833162dbec41b60a387a954e75779c0674b3c210409"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.1/purview-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e0c430da2efd39bef18f89a83c77aec31f2d43cc56618d312309e5e96a2296f"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.1/purview-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c44ad7fe4217c8792d32488d67aaba426491c5562c2c13f9cbe576bb087c6437"
    end
  end

  def install
    bin.install "bin/purview"
    doc.install Dir["share/doc/purview/*"]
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
