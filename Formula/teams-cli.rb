class TeamsCli < Formula
  desc "Microsoft Teams CLI for AI agents and automation"
  homepage "http://msteamscli.com/"
  version "0.14.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/upstream-v0.14.0/teams-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "190b72fa24b1ccc27fa0c671e7cef84282b664549dec46314706b808cee8e4b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/upstream-v0.14.0/teams-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "81c40861121e9fd58cc5073a381b68c3d08dd3e1aba2071ab3c0a56214f5acdc"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/upstream-v0.14.0/teams-v0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01195ad60239f6c7bc779fe575029d30d45679d4fc01193004c2908e4ef238ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/upstream-v0.14.0/teams-v0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b95568c8a6a8074740b654877a849f589289aa0802d4281228673d84e37da8b"
    end
  end

  conflicts_with "teams-cli-next", because: "both install a `teams` executable"

  def install
    bin.install "bin/teams"
    man1.install "share/man/man1/teams.1"
    man5.install "share/man/man5/teams-config.5"
    man7.install Dir["share/man/man7/*.7"]
    doc.install Dir["share/doc/teams/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
    assert_match "Microsoft Teams CLI", shell_output("#{bin}/teams --help")
  end
end
