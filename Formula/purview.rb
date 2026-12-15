class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.9.0/purview-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "26aa11be3ffa57fadef70e520ad8bac638df93d64bf2f1156b027e10e427d612"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.9.0/purview-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "6c2219000938a08d998a47fbe4351db51d256545353c6efb2b2496fda135014b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.9.0/purview-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ab75f6244f838043e75fda6cfab10f7547a92a15ae12207baf533e8641c5038"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.9.0/purview-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19583b23c5a9816a09e4fa97d2c9862e5af0130ed1ae60ab1fa1f4b76f451ad7"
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
