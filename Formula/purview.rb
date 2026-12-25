class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.11.0/purview-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "1d82831e1868f0544491da44f417dddc50700879073732209bd9d48832deaebf"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.11.0/purview-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "55b22f6a5f225dfe4b1275c660ba5b3172d3bd0b0a5815af8c6a0b3634088b90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.11.0/purview-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbc07652c201b8c9ebb8e741a2f615b7b6915b9d2b4000e0b7f31cac201ffdf5"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.11.0/purview-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9422f87f0d7b67f381f31059f784d54a1d9620b602db07b0ce9ea8ea88bb60bf"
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
