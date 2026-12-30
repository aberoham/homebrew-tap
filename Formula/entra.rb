class Entra < Formula
  desc "Microsoft Entra ID lookups, security posture, audit logs and opt-in writes"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.10.0/entra-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "3eb6a5a5a2e512a8e360b3f266ecfc64519100405dd6f5c3f6da674349f32fe2"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.10.0/entra-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "3f3f7f553101aea5098b136fdc5e4b71d998e8847c742f80d1c8c9c03fb08313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.10.0/entra-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a13ca22444dc1c8cd5fa441c7eeadf33a164ffd3e76cf2218f757630a53686db"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.10.0/entra-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8803f620d0ea79b6764c06e53a2e7963fb20de67ea24e0e5dcdbe1a4adb59f7d"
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
