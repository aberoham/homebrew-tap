class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.8"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.8/spo-v0.1.0-rc.8-aarch64-apple-darwin.tar.gz"
      sha256 "d29f8f76926f5b6e7ff38e8f68f70a4233606f2f5e4ecd803916c8cedc5675a7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.8/spo-v0.1.0-rc.8-x86_64-apple-darwin.tar.gz"
      sha256 "0014d2ae4b5804ea5a5d55f0b0ed41ef7986fe5600f309ad710b491a1c6c75b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.8/spo-v0.1.0-rc.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "304600027f97e715a32987745d41e669118cca349be4554b4e0fbf9245515052"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.8/spo-v0.1.0-rc.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd54ad7ff465df27af4d30c582e51bdc3ee4a12bb3f4f146b1ce7594b53de332"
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
