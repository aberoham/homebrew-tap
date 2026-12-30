class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.21"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.21/spo-v0.1.0-rc.21-aarch64-apple-darwin.tar.gz"
      sha256 "0e7ff8f0231121a4fb5eae6362e384b129164322d94bc8315c529bad65f4f7d8"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.21/spo-v0.1.0-rc.21-x86_64-apple-darwin.tar.gz"
      sha256 "f7a1de41828daec410c6e8333ecd99d57243feb92411b3756d1fb60dbe90916a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.21/spo-v0.1.0-rc.21-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b5d2ee822c2787d9ae0533b0c151aa1b247ec4d4ca6a2fb76f5103f1b3efef7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.21/spo-v0.1.0-rc.21-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba33eec91920532e414279d8b78718b2bc9240918846067fb1c5896a800be9c7"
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
