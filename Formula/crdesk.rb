# Written by crdesk's release workflow (scripts/formula.sh in shree-venkatesh/crdesk) for each
# release; edits here are replaced by the next one.
class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://crdesk.dev"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.0/crdesk-0.4.0-macos-arm64"
      sha256 "0451324d26484dcbcf6ebfb2adeab966456dcd3b41244c35ac6170fa5f3314e1"
    end
    on_intel do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.0/crdesk-0.4.0-macos-x64"
      sha256 "9ccc6a9287a5e3b9ce1cb714ef88e0a039b612ba2a24e69fb40e6a22b6ea7dd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.0/crdesk-0.4.0-linux-arm64"
      sha256 "6a2994b11ca85cba88b7fdb2250eeb685f08449c15f380f9c26b0790627ccaf7"
    end
    on_intel do
      url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.4.0/crdesk-0.4.0-linux-x64"
      sha256 "df34ccb0c999d124286c450c0ee8f1a93e8f76a79eee337140a36f19c50d33d9"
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
