class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.12.0-rc.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.0-rc.1/purview-v0.12.0-rc.1-aarch64-apple-darwin.tar.gz"
      sha256 "8966177fa108da45837e227519894cffa78ce263618a652b9fb3d4b5631a69c0"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.0-rc.1/purview-v0.12.0-rc.1-x86_64-apple-darwin.tar.gz"
      sha256 "0a970040c3cc9b5205c6ca0b6545c039cf094876dc9088b9c3b333325e3964c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.0-rc.1/purview-v0.12.0-rc.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "445bdd783f38fcb561b1df510afb6b8fe748847fe82f703b6c0b6b0d97036a86"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.12.0-rc.1/purview-v0.12.0-rc.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d0e27b1b8904ca31962df0bd5f205df5c7f186d3fad8c4b8c33bd1aa4423703"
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
