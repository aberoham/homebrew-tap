class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.0/purview-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "203c22c24cd23d7173b23fad09b5b2603f54f08c91eabed2a31b2acd8a8c819f"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.0/purview-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "a73467c602db00cc55ae225dc4cefa2eeeb4419a96a7a209e68c39be2bfb49df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.0/purview-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4613d13892b881916d4aac2e9a464034db93fe9dcd6b54d36b52ccae6136505a"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.7.0/purview-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4af9fc1e1cba873962342a335aaa371c518a4151b719e8b1a5ac7a00af6909ca"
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
