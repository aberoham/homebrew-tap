class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.17"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.17/spo-v0.1.0-rc.17-aarch64-apple-darwin.tar.gz"
      sha256 "d6fcf2dad6ac751461b4dd4800d5601738895350b24f5c00800ed080196d3aea"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.17/spo-v0.1.0-rc.17-x86_64-apple-darwin.tar.gz"
      sha256 "9cb641d4bebce6f3df16394c27a0b62e6b10db7058e97a5e212dd152e3c29f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.17/spo-v0.1.0-rc.17-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4c1ba3617ee44827f4692b41f36d775e897763b7f0496d823704e93c961ce4ed"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.17/spo-v0.1.0-rc.17-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b2682bb1a1cdee3d62c7e6b1b8707f9c6f678f330ac0e1396509f04182d86f4"
    end
  end

  def install
    bin.install "bin/spo"
    # Releases up to 0.1.0-rc.3 hold documents in place of the manual page.
    if File.exist?("share/man/man1/spo.1")
      man1.install "share/man/man1/spo.1"
    else
      doc.install Dir["share/doc/spo/*"]
    end
  end

  def caveats
    <<~EOS
      spo needs an app registration in your own Microsoft Entra ID tenant.
      Setup: https://github.com/aberoham/ms-spo-cli/blob/main/docs/auth.md
    EOS
  end

  test do
    assert_match "spo #{version} ", shell_output("#{bin}/spo version")
    assert_match "SharePoint Online", shell_output("#{bin}/spo --help")
  end
end
