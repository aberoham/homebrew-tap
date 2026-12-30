class Entra < Formula
  desc "Microsoft Entra ID lookups, security posture, audit logs and opt-in writes"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.20.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.20.0/entra-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "be33ad77e57a499d05a7c6167b29f65953c2e1de5eb2aac55ffd8bb1037f5816"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.20.0/entra-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "039ab1df9efbd98882d3950a757e058110aa1a9327e1870b875fd902d450d2d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.20.0/entra-v0.20.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91edd847ae86dc7530a13c2ce6e5f00343fd47d442f7a57e7072d598743f6a94"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.20.0/entra-v0.20.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19b3545baabca4e43c0a4519dc33c4c249637e108b3099aa9d97812c4b96cfef"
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
