# shree-venkatesh/homebrew-tap

Homebrew formulae for shree-venkatesh's projects.

```bash
brew install shree-venkatesh/tap/<formula>
```

Or add the tap once and use short names:

```bash
brew tap shree-venkatesh/tap
brew install <formula>
```

## Formulae

| Formula | Description | Project |
| --- | --- | --- |
| `almost-arc` | Make Zen Browser look and behave like Arc | [Almost-Arc](https://github.com/shree-venkatesh/Almost-Arc) |
| `crdesk` | Review your coding agent's changes locally, as change requests, instead of in GitHub PRs | [crdesk](https://github.com/shree-venkatesh/crdesk) |

### almost-arc

```bash
brew install shree-venkatesh/tap/almost-arc
almost-arc install        # quit Zen first
```

After `brew upgrade almost-arc`, and after every Zen update, run `almost-arc install` again. To remove it, run `almost-arc uninstall`, then `brew uninstall almost-arc`.

### crdesk

```bash
brew install shree-venkatesh/tap/crdesk
crdesk up                 # in a repo you want reviewed
```

To update, run `crdesk update` (or click Update on the page); it runs `brew upgrade crdesk` and restarts the hub. Each crdesk release updates this formula (through its release workflow).
