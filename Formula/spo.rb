class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.16"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.16/spo-v0.1.0-rc.16-aarch64-apple-darwin.tar.gz"
      sha256 "c154a8fe15e68a193c0f9383beab2c99456c61da180e589cedb64ec9b7de51da"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.16/spo-v0.1.0-rc.16-x86_64-apple-darwin.tar.gz"
      sha256 "986a2ff0e907f519e04d812c6c55a10e4ffbe4f239d0dfcc7032d19f240e7d62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.16/spo-v0.1.0-rc.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ccb307ec8ca0c526ba7c751871d2b2d136031bf9bd30de222b3e388116a9f22"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.16/spo-v0.1.0-rc.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b2de7a9b64a628f4738d13cbc901966e00cde4a1b26576ef446a28defa324be"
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
