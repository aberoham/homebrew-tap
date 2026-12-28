class TeamsCliNext < Formula
  desc "Microsoft Teams CLI for AI agents and automation (fork prereleases)"
  homepage "http://msteamscli.com/"
  version "0.14.1-alpha.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/v0.14.1-alpha.1/teams-v0.14.1-alpha.1-aarch64-apple-darwin.tar.gz"
      sha256 "af0e2721b7eb37cb457eee1e943d4c8428596f44dbc6dca853777dc584b90b74"
    end
    if Hardware::CPU.intel?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/v0.14.1-alpha.1/teams-v0.14.1-alpha.1-x86_64-apple-darwin.tar.gz"
      sha256 "a3aeb3450f33a324d883b171813f3530be4a7ccf5a8688dc5620b5043277cd3d"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/v0.14.1-alpha.1/teams-v0.14.1-alpha.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "28c4639cd411536007c7f0d371204b4e91d8eb7e9c2378b5908072707730dfd1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/aberoham/ms-teams-cli/releases/download/v0.14.1-alpha.1/teams-v0.14.1-alpha.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "91fc2d187e9bb7a4579b6915bbcaa19c5755fa132c978b1f8b236ac38b7100a1"
    end
  end

  conflicts_with "teams-cli", because: "both install a `teams` executable"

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
