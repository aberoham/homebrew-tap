class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.12"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.12/spo-v0.1.0-rc.12-aarch64-apple-darwin.tar.gz"
      sha256 "49d37e6acbdc7ac086fabbc5c76cc6d5add1f02cb0b82de343eb0ce5c9e31c33"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.12/spo-v0.1.0-rc.12-x86_64-apple-darwin.tar.gz"
      sha256 "d6947d6faac4c06f3877d0ff1bb97a4fb90eeb27ff276e6460f61dbbed8baee6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.12/spo-v0.1.0-rc.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29a8a45d8167aa1f4c86e0339658a73ba48fd7d68eb0fcede502519a49298503"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.12/spo-v0.1.0-rc.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f67f77a926ad9f3ea30a956cc2fee91d33a7f223034f62e47fcd8e4758157700"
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
