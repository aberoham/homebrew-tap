class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.6"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.6/spo-v0.1.0-rc.6-aarch64-apple-darwin.tar.gz"
      sha256 "705a84f688079b42ce61dfc87aa7e94a94b543f1e76c1e838f0d3f9c5db6e789"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.6/spo-v0.1.0-rc.6-x86_64-apple-darwin.tar.gz"
      sha256 "0e2c60af90cf39997278ce63ea575193b7d51dc310b40b1862719279cb22200e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.6/spo-v0.1.0-rc.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63d81d609e93e047c9a197270bb131160abe5005577cfdb983baba58e643d626"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.6/spo-v0.1.0-rc.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80da7db92a8dd8028a6dc83ca9430d3e78abcf7b86d3a7c108f6259dc29d36b0"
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
