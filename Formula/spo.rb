class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.15"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.15/spo-v0.1.0-rc.15-aarch64-apple-darwin.tar.gz"
      sha256 "847c7a18609dc97dd0e355cd3a100fe6999e17b5f10282ace79a7a684fb9cced"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.15/spo-v0.1.0-rc.15-x86_64-apple-darwin.tar.gz"
      sha256 "ef51a0a873e396ec1fae3b6a185190cd97578a12461dbd421aeb1f644846f4a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.15/spo-v0.1.0-rc.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "302429054813b59a74c7720255cd9a20514733316c032ed511603784a2abea5f"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.15/spo-v0.1.0-rc.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa5aa869b938d93e0aa2e2bc017bdb3414dc501a651b7969b0c3b11e8b6d2860"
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
