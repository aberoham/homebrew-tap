class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.9"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.9/spo-v0.1.0-rc.9-aarch64-apple-darwin.tar.gz"
      sha256 "55206230c46913c1a496c3f5f8c1533932f266ad254f42a379dea0a56d0e7a94"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.9/spo-v0.1.0-rc.9-x86_64-apple-darwin.tar.gz"
      sha256 "2098a4300dbb3897be8a1c3e3a829977f0f3c0170d48cbeedae6ac2c5dd7e424"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.9/spo-v0.1.0-rc.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8035fc1fc7310d6be48ac7c82fb4fa7c86d68dea984aa1a7c142250ea7b95701"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.9/spo-v0.1.0-rc.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f6edc62b3b88fa391d5aba7c9ef35b2b6e6df00c8030c9a04448f0fe695e54e"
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
