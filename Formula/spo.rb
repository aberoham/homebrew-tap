class Spo < Formula
  desc "Read SharePoint Online from the command-line"
  homepage "https://github.com/aberoham/ms-spo-cli"
  license "MIT"
  version "0.1.0-rc.19"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.19/spo-v0.1.0-rc.19-aarch64-apple-darwin.tar.gz"
      sha256 "ea6eddcc8dba3c043167bf13e185efae70572a7e1f85aa7a25bcd900c894a6d8"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.19/spo-v0.1.0-rc.19-x86_64-apple-darwin.tar.gz"
      sha256 "c34515dbda79f4f1ce1eabcae433178fbcfaba36e310a14d7769d84da66feccc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.19/spo-v0.1.0-rc.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c3e7319633c8fba6ae1be4baaacdb77b87bd4d669ea0d3f13be853dd3d2509f"
    end
    on_intel do
      url "https://github.com/aberoham/ms-spo-cli/releases/download/v0.1.0-rc.19/spo-v0.1.0-rc.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd6f7d8f284aea08d87e53bc495ab0df44b16ad6d982e0ba88b72c7fe1608b44"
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
