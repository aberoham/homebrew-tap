class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.13"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.13/spo-v0.1.0-rc.13-aarch64-apple-darwin.tar.gz"
      sha256 "b34729b3ee66ce5dc8aeadbb15723ad4c53c87de1210ec999b05fca31cc0c0c7"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.13/spo-v0.1.0-rc.13-x86_64-apple-darwin.tar.gz"
      sha256 "32d59bb4eb5558ebc61d3a2b04c4ac1d8bf4b3a178eaef921ba05db5d7346ed0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.13/spo-v0.1.0-rc.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a44e888e025e4b75164d153419fa93c3e977a73e72f03eae1d0091a22d9de091"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.13/spo-v0.1.0-rc.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7def9475b81fa282e35be6d160016111e8c53e6d4dadb9e6dc853af1bd4ed3e2"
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
