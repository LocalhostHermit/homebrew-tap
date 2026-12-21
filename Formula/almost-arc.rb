class AlmostArc < Formula
  desc "Make Zen Browser look and behave like Arc"
  homepage "https://github.com/localhosthermit/Almost-Arc"
  url "https://github.com/localhosthermit/Almost-Arc/releases/download/v1.3.6/almost-arc-1.3.6.tar.gz"
  sha256 "b9bfd382fd1b103ff7ffb2a2ca14462d4ab651763392bd1a3062a8825182b206"
  # bumped when only the wrapper below changes, so `brew upgrade` rebuilds it
  # (the release workflow drops it when it moves url / sha256 to a new release)
  revision 1
  license "MPL-2.0"

  def install
    libexec.install Dir["*"]
    (bin/"almost-arc").write <<~SH
      #!/bin/bash
      # almost-arc: installs Almost Arc into your Zen profile (Homebrew wrapper).
      set -euo pipefail

      # --beta: install the newest tag straight from GitHub: vX.Y.Z, or vX.Y.Z-beta.N
      # (a beta for Release X.Y.Z, sorted before it). Tags that never became a
      # Release (and so never reached Homebrew) are the beta channel.
      beta_install() {
        local repo="localhosthermit/Almost-Arc" tag tmp
        # (no backslashes: this text goes through a Ruby heredoc)
        tag="$(curl -fsSL "https://api.github.com/repos/$repo/tags?per_page=100" |
          grep -oE '"name": *"v[0-9]+[.][0-9]+[.][0-9]+(-beta[.][0-9]+)?"' |
          grep -oE '[0-9]+[.][0-9]+[.][0-9]+(-beta[.][0-9]+)?' |
          awk -F'[.-]' '{ b = (NF > 3) ? $5 : 999999; print $1, $2, $3, b, $0 }' |
          sort -k1,1n -k2,2n -k3,3n -k4,4n | tail -n 1 | awk '{ print $5 }')" || true
        [ -n "$tag" ] || { echo "Couldn't find the latest tag on GitHub." >&2; exit 1; }
        tmp="$(mktemp -d)"
        trap "rm -rf '$tmp'" EXIT
        echo "Downloading Almost Arc $tag (beta)..."
        # the release file (counted downloads), else GitHub's source archive
        curl -fsSL "https://github.com/$repo/releases/download/v$tag/almost-arc-$tag.tar.gz" -o "$tmp/a.tar.gz" 2>/dev/null ||
          curl -fsSL "https://github.com/$repo/archive/refs/tags/v$tag.tar.gz" -o "$tmp/a.tar.gz"
        mkdir "$tmp/app"
        tar -xzf "$tmp/a.tar.gz" -C "$tmp/app" --strip-components 1
        ALMOST_ARC_BETA=1 "$tmp/app/install.sh"
        echo
        echo "You're on the beta ($tag). 'almost-arc install' (without --beta) goes back"
        echo "to the Homebrew version, #{version}."
      }

      case "${1:-}" in
        install)
          shift
          if [ -d "$HOME/.almost-arc" ]; then
            echo "Almost Arc is already installed with the curl installer (~/.almost-arc)."
            echo "Either keep using that and remove this one:"
            echo
            echo "  brew uninstall almost-arc"
            echo
            echo "or remove the curl install first (/usr/local/bin/almost-arc uninstall),"
            echo "then run 'almost-arc install' again."
            exit 1
          fi
          if [ "${1:-}" = --beta ]; then beta_install; exit; fi
          exec "#{libexec}/install.sh" "$@" ;;
        update|upgrade)
          shift
          brew="#{HOMEBREW_PREFIX}/bin/brew"
          "$brew" update
          # Homebrew 6 refuses a formula from a tap you haven't trusted, which includes one installed
          # before Homebrew 6. Then trust only this formula, as installing it by its full name does.
          err="$(mktemp)"
          if ! "$brew" upgrade almost-arc 2>"$err"; then
            cat "$err" >&2
            formula="$(grep -oE 'formula [^ ]+/[^ ]+/[^ ]+ from untrusted tap' "$err" | head -n 1 | awk '{ print $2 }')" || true
            rm -f "$err"
            [ -n "$formula" ] || exit 1
            echo "Homebrew 6 upgrades only formulae you trust. Trusting $formula (this formula only, as installing it by that name does), then upgrading again."
            "$brew" trust --formula "$formula"
            "$brew" upgrade almost-arc
          else
            cat "$err" >&2
            rm -f "$err"
          fi
          # run the newly installed version's wrapper (passes --beta through)
          exec "#{HOMEBREW_PREFIX}/bin/almost-arc" install "$@" ;;
        uninstall) shift; exec "#{libexec}/uninstall.sh" "$@" ;;
        -v|--version|version) echo "almost-arc #{version}" ;;
        *)
          echo "Usage: almost-arc <command>"
          echo
          echo "  install     Install Almost Arc into Zen again, e.g. if a Zen update switched it off (asks to quit Zen if it's open)"
          echo "  update      Get the latest Almost Arc from Homebrew and install it (asks to quit Zen if it's open)"
          echo "  uninstall   Remove Almost Arc from your Zen profile"
          echo "  --version   Print the installed version"
          echo
          echo "  --beta      With install or update: use the newest tagged version, which may"
          echo "              not be in Homebrew yet. A plain 'install' goes back to Homebrew's."
          [ -z "${1:-}" ] || [ "$1" = "help" ] || [ "$1" = "-h" ] || [ "$1" = "--help" ] || exit 1
          ;;
      esac
    SH
    chmod 0755, bin/"almost-arc"
  end

  def caveats
    <<~EOS
      Homebrew only downloads Almost Arc. To put it into Zen, run (it asks to quit Zen if it's open):
        almost-arc install

      Later, `almost-arc update` gets the newest Almost Arc and installs it.
      If a Zen update ever switches it off (Zen shows a notice),
      run `almost-arc install` again.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/almost-arc --version")
  end
end
