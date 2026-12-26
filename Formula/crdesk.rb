# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.0/crdesk-0.5.0-macos-arm64"
      sha256 "680e125ce836860bc80e67f33962368c7c322d518bb3f81b2fccbf02a54a6aa9"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.0/crdesk-0.5.0-macos-x64"
      sha256 "70670b7afd154cca203360f5cae298bb5b98e16d99c653b533cc101895df9116"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.0/crdesk-0.5.0-linux-arm64"
      sha256 "b6330797b690f022b31c772466e234e04e1eebba7f22b36d468e42d3dc8de0ca"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.0/crdesk-0.5.0-linux-x64"
      sha256 "7d1e4b85a1d03f7c23fd0634880567ff5cd69f899abbca537eecf184c786c9c4"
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
