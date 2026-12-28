# Written by crdesk's release workflow (scripts/formula.sh in localhosthermit/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.3/crdesk-0.5.3-macos-arm64"
      sha256 "289527dbff7b3f18aa81f1774ebed6cc39bdd8f5074ec7fbbd816fa30a592073"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.3/crdesk-0.5.3-macos-x64"
      sha256 "953c43a86b598c42c9b5adde08dfa31a506affcaff6d2338628d3bd490b98f0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.3/crdesk-0.5.3-linux-arm64"
      sha256 "8f671e536d019abd8cb63d0ee0e6d76a94169dba7fec0dcf9ae99ccf546c91a3"
    end
    on_intel do
      url "https://github.com/LocalhostHermit/crdesk/releases/download/v0.5.3/crdesk-0.5.3-linux-x64"
      sha256 "7ed86049f359ed479f7b758d494ee9c79a838e0bed8d72d3c19048b10fa04ac1"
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
