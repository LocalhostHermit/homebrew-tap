class Crdesk < Formula
  desc "Review your coding agent's changes locally, as change requests, instead of in GitHub PRs"
  homepage "https://github.com/shree-venkatesh/crdesk"
  url "https://github.com/shree-venkatesh/crdesk/releases/download/v0.3.1/crdesk-0.3.1.tar.gz"
  sha256 "bb4b5673a2e239025dbb1fffc992c219d869b8510706c8dd0d7721f597d4f5b7"
  license "MIT"

  depends_on "node"

  def install
    # the release file comes built: the pages and the run-time packages are already in it
    libexec.install Dir["*"]
    (bin/"crdesk").write_env_script libexec/"bin/main.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    <<~EOS
      Start the hub in a repo you want reviewed:
        crdesk up

      To update, use `crdesk update` (or the Update button on the page): it runs
      `brew upgrade crdesk` and restarts the hub. If you run `brew upgrade` yourself,
      restart the hub afterwards: crdesk down --all && crdesk up

      For Claude Code, link the skill once (then /crdesk):
        ln -s "#{opt_libexec}/skills/crdesk" ~/.claude/skills/crdesk
    EOS
  end

  test do
    assert_match "Usage: crdesk", shell_output("#{bin}/crdesk --help")
  end
end
