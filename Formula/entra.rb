class Entra < Formula
  desc "Read-only Microsoft Entra ID directory lookups from the command line"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.9.4"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.4/entra-v0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "6abccf52c7fbccc9e5ed765f59bef23fdfb4e39a56b38a67bd328edc71bdb724"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.4/entra-v0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "414ef5f70072899f489b4f47db8eb65fff2e7a35cb4b36fbdf2371b219db98a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.4/entra-v0.9.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e5091b1cd5b0a4b99ec5aa1af469b8422690ca86b5677269185fa355e0eeca75"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.4/entra-v0.9.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5d64d7abda2e4d941130d1d1fdfcbc83d2fe3ddcb37967c3b376ae5f8942446f"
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
