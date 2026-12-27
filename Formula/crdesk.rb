# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.2/crdesk-0.5.2-macos-arm64"
      sha256 "9cb83758a1637c943369d9f0e3b61ce458734aed8fd9f52b079dedee7a0f49f0"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.2/crdesk-0.5.2-macos-x64"
      sha256 "5c27fa781be206485555e5bf8bdf7bf0302438b7b7b5f19e420a73868ba31e63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.2/crdesk-0.5.2-linux-arm64"
      sha256 "80ffb8fa39a0205fbc1dfeb1769765223e295c108d7f7c20f7dfc21e89415651"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.2/crdesk-0.5.2-linux-x64"
      sha256 "05e17278bfab10ed86e62e374877e69c8b4e748deff4b238c847faf4e2af1f89"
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
