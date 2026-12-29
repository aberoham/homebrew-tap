class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.5"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.5/spo-v0.1.0-rc.5-aarch64-apple-darwin.tar.gz"
      sha256 "b686ce2be575210e302512b1adef59bdc125ad23a7e440a69de30af420fa4b08"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.5/spo-v0.1.0-rc.5-x86_64-apple-darwin.tar.gz"
      sha256 "198bf85fe1937def8b8939dbec2de723c31f9bc8256109ba976c1bda1b5a663d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.5/spo-v0.1.0-rc.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f784b1c16f87a53a3fea997939c6612e621cb169b83d043d81964c829f1ec1b0"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.5/spo-v0.1.0-rc.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f0e13033a972315c68317fc2bba2d2c46107f70f5fb95cc36f4be2b6f03e1e2"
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
