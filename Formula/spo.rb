class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.10"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.10/spo-v0.1.0-rc.10-aarch64-apple-darwin.tar.gz"
      sha256 "c96817cf22dd9ac652945d4fe8c810763a8624c677dda5afa88c800a4edec9cd"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.10/spo-v0.1.0-rc.10-x86_64-apple-darwin.tar.gz"
      sha256 "7440d00b22532bc69192c433fdc68003a4ee888a6cc0849aa508c561d42adb2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.10/spo-v0.1.0-rc.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b58c7bc012524e2b82b1e8bb990e7525f48b714c23172599354df8f6dbe1a5d"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.10/spo-v0.1.0-rc.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "653178d5524f7f6e919c4fa809552140f8782a80295f31874dd61679eb8537f0"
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
