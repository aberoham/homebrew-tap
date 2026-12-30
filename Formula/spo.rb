class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.2.0/spo-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "3376b8f46194c55653fb618627fdc43110d28dce67f8c266458c0105bda830a5"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.2.0/spo-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "f604104a568592a3a52862c2313eb7860b5c2a6dc0de5c3356527715f56f71d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.2.0/spo-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f37546f28847137dc53ca40b1419ffdae66035b95977350b43b1337e1eab847"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.2.0/spo-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "06e3989c8b8c712bdf6bfea7452deb6dfd2d9601bd3b44bc4ff1f6a366eb1ac6"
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
