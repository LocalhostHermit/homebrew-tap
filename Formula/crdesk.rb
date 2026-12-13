# Written by crdesk's release workflow (scripts/formula.sh in shree-venkatesh/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.1/crdesk-0.4.1-macos-arm64"
      sha256 "1a1a68a35d8348ac21377fdd263498e556f287359812283be31ecff873525e23"
    end
    on_intel do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.1/crdesk-0.4.1-macos-x64"
      sha256 "37e438e2c132acbfe47149b7140e89b55980eda898aee484cb70c03b7f94efb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.1/crdesk-0.4.1-linux-arm64"
      sha256 "429aa00b4429955cfe2bb1bcf6b014c4325d72b664ae40b002c34c07f7bae16e"
    end
    on_intel do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.1/crdesk-0.4.1-linux-x64"
      sha256 "db54a6292250bad93a92a1cf47dce73b3e0e18835ac6a328bbae990201dd17c1"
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
