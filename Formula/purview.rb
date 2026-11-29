class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.0/purview-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2f8fce4e53eea895feab5840b46f6ca44833ce88bee26378dbec27784c601ed6"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.0/purview-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "dbd5aa6abdb8b8299c76e3cc8d70b52e83798ad90f955fc7be865f819bbdd2b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.0/purview-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05242050a755161dbdea03deca3bc3d8c921980addaebf02687427f708d25ccd"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.5.0/purview-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69a2d673e1241891e7eccfadeeac6c8b12f2fda89a38516ce4e12deff54c1cef"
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
