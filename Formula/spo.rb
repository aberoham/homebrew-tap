class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.23"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.23/spo-v0.1.0-rc.23-aarch64-apple-darwin.tar.gz"
      sha256 "b602f5da216246191b5992e1759bb07415ac11eae7b249535d376bd3ea663fd2"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.23/spo-v0.1.0-rc.23-x86_64-apple-darwin.tar.gz"
      sha256 "738ba1d002cd7df13b41de42fddc7afe9ffa164b0a1d4df5cd6d3dbcd2a59918"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.23/spo-v0.1.0-rc.23-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a51514930977bdf0791edc56af08432f9834144b5bc07607b50f2be0d433eb8"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.23/spo-v0.1.0-rc.23-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b11409827a3be73606b0f3f43d47490819174046bf820403997fda26bde8299c"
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
