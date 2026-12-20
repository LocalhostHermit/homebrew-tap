# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.2/crdesk-0.4.2-macos-arm64"
      sha256 "4a428f079437772d4653f87fb31d51148b919971a64f7eec4b5d85b82106fbea"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.2/crdesk-0.4.2-macos-x64"
      sha256 "cfdc5566adf80c992919e33001f47d1769485feb6abfe4b36bfa762a15297c77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.2/crdesk-0.4.2-linux-arm64"
      sha256 "4ef0262a37612fea3700e0bda2269bda48ed464a49c0ed9afd6102426184c866"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.4.2/crdesk-0.4.2-linux-x64"
      sha256 "5781570be75fbb72661cfb9f42ca1447a485310c20fc725394adac7cef9525e5"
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
