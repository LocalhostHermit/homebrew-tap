# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.1/crdesk-0.5.1-macos-arm64"
      sha256 "57a8d1d2f8b3b155c2d51da055c6352844311d8458a5df2b6bbea4fa93b5d4ab"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.1/crdesk-0.5.1-macos-x64"
      sha256 "75618b606abef19d6e495fa86409df3c9c9f86b269d8a724aec35d51465325c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.1/crdesk-0.5.1-linux-arm64"
      sha256 "893cf48d3e824425865ae6f7c10d280b86a95e5c3070986d0e60d6d4c8f8d68d"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.1/crdesk-0.5.1-linux-x64"
      sha256 "fa0d3028b81cb6ab4c4f65e6324f96eee9ef6a0554e04096ac9e22a6df38201f"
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
