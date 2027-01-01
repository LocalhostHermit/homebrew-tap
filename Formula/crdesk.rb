# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.6.0/crdesk-0.6.0-macos-arm64"
      sha256 "c4dbdd37f9d2d5fb2cf5fb2a3362f0d3ae0d4573cf43184c2ff7234a1006f869"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.6.0/crdesk-0.6.0-macos-x64"
      sha256 "c51227067cc37ca369ce66c3c52caaa55a305fabf0ab09e8b2d0ec88aa88e054"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.6.0/crdesk-0.6.0-linux-arm64"
      sha256 "0e5d0281da7d56df24ad27c8e73458c57a2cf74386b44d39ed974268294ff817"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.6.0/crdesk-0.6.0-linux-x64"
      sha256 "ad64711f5a1b819771a8a1d652a8ecc6a29b2b19d04cad0c40db11bce32fb3b6"
    end
  end

  def install
    # one executable file, with Node built in
    bin.install Dir["crdesk-*"].first => "crdesk"
  end

  def caveats
    <<~EOS
      Start the hub in a repo you want reviewed:
        crdesk up

      Set up your coding agent once, e.g. for Claude Code (then /crdesk):
        crdesk install claude-code
      crdesk install lists the other agents.

      To update, use `crdesk update` (or the Update button on the page): it runs
      `brew upgrade crdesk` and restarts the hub. If you run `brew upgrade` yourself,
      restart the hub afterwards: crdesk down --all && crdesk up
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crdesk --version").strip
  end
end
