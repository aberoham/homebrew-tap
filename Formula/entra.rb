class Entra < Formula
  desc "Read-only Microsoft Entra ID directory lookups from the command line"
  homepage "https://github.com/aberoham/ms-entra-cli"
  license "MIT"
  version "0.9.1"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.1/entra-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "7bc2f936e2572619d474dcca5f12f97bb253e32e90adc84cf2438c0de118f719"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.1/entra-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "b5d831a48cb3258a43bc7aadba420000806f5c1b3a677504b167ab2ae0ef295f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.1/entra-v0.9.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "795e55a64f94c2b58bf747083a1bffa847e6610bbf0b9d1ee29c8a92c48daea9"
    end
    on_intel do
      url "https://github.com/aberoham/ms-entra-cli/releases/download/v0.9.1/entra-v0.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da278a12b12dfd7bdcde9517991b9c12b6ae678c17a7a974a4c6db65685f7772"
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
