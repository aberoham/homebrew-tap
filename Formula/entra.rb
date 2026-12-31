class Entra < Formula
  desc "Microsoft Entra ID lookups, security posture, audit logs and opt-in writes"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.22.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.22.0/entra-v0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "cafb01daff1416cfc47c00703dc987f90f509bb4aca7143a981de38b4fa4ab44"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.22.0/entra-v0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "0f181000c1fbcbeee6d071f646a37b29c85c31d1199427a6a21532d4bdccd196"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.22.0/entra-v0.22.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f261d6700c4d87c5482b5a22f1122fd8fe95e2c3d2f73b7a8746a8fac90bc5dc"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.22.0/entra-v0.22.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b97eb293f4ca70adc06c1d83f5ec7746c6915e433b0db78eb32e5b6c9ff03f7"
    end
  end

  def install
    # From 0.7.0 the macOS archives carry entra inside a signed Entra.app,
    # whose embedded provisioning profile authorises the keychain
    # entitlements, and bin/entra is a relative link into it. The bundle
    # must stay whole, so it goes under the prefix and bin links into it.
    # Earlier releases, still installable for a rollback, ship a bare binary.
    if File.directory?("Entra.app")
      prefix.install "Entra.app"
      bin.install_symlink prefix/"Entra.app/Contents/MacOS/entra"
    else
      bin.install "bin/entra"
    end
    doc.install Dir["share/doc/entra/*"]
  end

  def caveats
    <<~EOS
      entra needs an app registration in your own Microsoft Entra ID directory.
      Setup: #{doc}/docs/auth.md

      From 0.1.1, macOS releases are Developer ID signed, so the Keychain's
      "Always Allow" persists across upgrades. Expect one more prompt on the
      first upgrade from an earlier release. Do not re-sign the installed
      binary, or its enclosing Entra.app if present. See "macOS keychain
      prompts after every upgrade" in #{doc}/docs/troubleshooting.md
    EOS
  end

  test do
    assert_match "entra #{version}", shell_output("#{bin}/entra version")
    assert_match "Microsoft Entra ID", shell_output("#{bin}/entra --help")
  end
end
