class Entra < Formula
  desc "Read-only Microsoft Entra ID directory lookups from the command line"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.8.0/entra-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "526c9c222147aa138597f3835f8449c905eb6c36bec573385160737576d0d924"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.8.0/entra-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "89241b5577661280e4b4c0f2fd1d7e716336bd99b7287e18609c941bd31d1cd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.8.0/entra-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38349364c646085e2c6b74ba1dff464ce6d2ce1a505b26a6b9bd41cf26b4d769"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.8.0/entra-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b62b4087a8381d781f4f29c13fa21bed9a78c111091fad173d0015886f6e5db7"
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
