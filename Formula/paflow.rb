class Paflow < Formula
  desc "Read Power Automate cloud flows from the command-line"
  homepage "https://github.com/aberoham/ms-powerautomate-cli"
  license "MIT"
  version "0.1.0-rc.5"

  on_macos do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.5/paflow-v0.1.0-rc.5-aarch64-apple-darwin.tar.gz"
      sha256 "8db3ca36c5444e5c4ad7908fccc79fb1d3e957b5cf5c420b9e7c553ef609fe28"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.5/paflow-v0.1.0-rc.5-x86_64-apple-darwin.tar.gz"
      sha256 "b7e2bff36c5191e3662dd1a1cc52cfa550560fecf7cbbc246ee906e998c14aa2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.5/paflow-v0.1.0-rc.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2fac31707973d5a4db702d8b8eb6ef27d7247505e4461fc8fecdd28eb265d07"
    end
    on_intel do
      url "https://github.com/aberoham/ms-powerautomate-cli/releases/download/v0.1.0-rc.5/paflow-v0.1.0-rc.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38e532b7ae04da2f261d8d328a86ccb9ab1cf5094d77763e4a6c804cd33750c7"
    end
  end

  def install
    bin.install "bin/paflow"
  end

  def caveats
    <<~EOS
      paflow needs an app registration in your own Microsoft Entra ID tenant.
      Setup: https://github.com/aberoham/ms-powerautomate-cli/blob/main/docs/auth.md
    EOS
  end

  test do
    assert_match "paflow #{version} ", shell_output("#{bin}/paflow version")
    assert_match "Power Automate", shell_output("#{bin}/paflow --help")
  end
end
