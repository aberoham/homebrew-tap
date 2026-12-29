class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.14"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.14/spo-v0.1.0-rc.14-aarch64-apple-darwin.tar.gz"
      sha256 "6c3122b59d8fd825bc32a1e095427c3001fe097544fd4b9844e06daeb7ec6a4c"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.14/spo-v0.1.0-rc.14-x86_64-apple-darwin.tar.gz"
      sha256 "edac2efa9183d0f9dfc55b4a0457289f4ba5aec694d418ff3f17914cc9539a45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.14/spo-v0.1.0-rc.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23395a5a203d16c92687bb2ba1a18ba6faf4f8bfb14239102376ac5228791d17"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.14/spo-v0.1.0-rc.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d047b83655d460f122adb94513c455b6b321b3ff35c30afc05fce70bedea0c5"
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
