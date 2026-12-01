class Purview < Formula
  desc "Microsoft Purview eDiscovery (Premium) searches and exports from the command line"
  homepage "https://github.com/aberoham/ms-purview-cli"
  license "MIT"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.6.0/purview-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "d15325781b0b908a40e618199184aba90680ffe0f7742a20470e36937c880ebe"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.6.0/purview-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "206939778d9e7e72c64cee1ce4c5ccb15411d30edc552b6ccdd4e83d56a52e46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.6.0/purview-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "172ee8bfe89bbf3204817afb74e710b41701ac3323e9eaf48a0406ad0f98a82d"
    end
    on_intel do
      url "https://github.com/aberoham/ms-purview-cli/releases/download/v0.6.0/purview-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d95c83dccf1b0c78393cc4b8519e35877f4351c629145976f0cea98fc9503f99"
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
