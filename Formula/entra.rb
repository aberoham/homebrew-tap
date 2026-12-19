class Entra < Formula
  desc "Read-only Microsoft Entra ID directory lookups from the command line"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.0/entra-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "a002df6384e598c1cd93d13a991753c06188ba32849e9743eb95712c528d35f8"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.0/entra-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9b5ce73c36a4f63aedc56fa4b2d6578c1c9befb84d5ecaf722714fcda495d70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.0/entra-v0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "802ccc1408bc3f4334d91673713e47ccc7cef68982ead4c9d82d163bf00b3b98"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.0/entra-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb95b423eec4712644a0b2bea52d74b067bea8089c089d41d26c6910829132b3"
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
