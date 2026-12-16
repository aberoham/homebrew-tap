class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.10.0/purview-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "18849388ce32b000243d871b1a96484a18441d721553b0c1a894c592292ca6d4"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.10.0/purview-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "e4393c0fb80bebe9fb4ee831bc06c8cb0c66fa3adc90a9555b8894a49366781b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.10.0/purview-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3c2ea2453afe700775894810f2c3ff70fdb0787fa418f2bc6c68846e5044d9f3"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.10.0/purview-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc280306d4064007170b5deffd9cebb3790a493e63d99b553d3af786ba6e81c6"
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
