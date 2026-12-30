class Entra < Formula
  desc "Microsoft Entra ID lookups, security posture, audit logs and opt-in writes"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.21.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.1/entra-v0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "069e3f08ff4bc2fadbeffb4f39028a267895704785ad6457ac6e995e8152c0d2"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.1/entra-v0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "a0ff955c9e090d624f23131bd5e40cbd64edc69f64fe6df6a380f3f7b6dd9b72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.1/entra-v0.21.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa9eaa7edec0de7b4e5fcbcd1446f9802e48ca5b325e73c527c16045508d07b5"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.1/entra-v0.21.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b854494069ef279adca85e893e3982b32acd054b285246df0899044039dc66f"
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
