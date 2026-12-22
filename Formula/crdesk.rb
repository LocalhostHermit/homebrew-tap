# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.3/crdesk-0.4.3-macos-arm64"
      sha256 "de06d92b8c9bc7ffb94249c0365c71b78fe54f2c4ddd3748fd386b3d6188accc"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.3/crdesk-0.4.3-macos-x64"
      sha256 "47a999e1c2e2c7b53c904dfa24b8105b90dd8aeadef9f396b1e7623befb2e0a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.3/crdesk-0.4.3-linux-arm64"
      sha256 "3051f62d830a7e0db3a75ae2dfc93b880bac5d76b377a53389d5de0a7098ea63"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.3/crdesk-0.4.3-linux-x64"
      sha256 "61738db6cf438c7e2a0658066f4bb3cf81b0fa32be6b79c08f9712ce93607c06"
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
