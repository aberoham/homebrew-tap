class Entra < Formula
  desc "Microsoft Entra ID lookups, security posture, audit logs and opt-in writes"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.21.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.0/entra-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "578b157e44462ab40e5b1cb8d71a189fe904694ff5018455acc616730e3dcac5"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.0/entra-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "d9e98cdccb18438c0eff08463e5bc875888122e24ecb665c36b89190c2d20f96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.0/entra-v0.21.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f22b1eb5dbc170098714974f8bbe04d1830b4c26e63991f841ea430894eeffb"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.21.0/entra-v0.21.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ecbfe826f1963a7ceef63ccfdfab63fb4fddc311b4bf8674e473ec58f66583fd"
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
