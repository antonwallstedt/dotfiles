# dotfiles

My Mac setup. Small on purpose. Decisions and reasons: `setup/mac` in my vault.

## Structure

One folder per topic (`zsh`, `git`, `ghostty`, ...). In a topic:

| File | Meaning |
|---|---|
| `links` | one line per file to link: `<file in topic>  <target>`. `script/link` creates them |
| `path.zsh` | loaded first by `zshrc` (PATH changes) |
| `*.zsh` | loaded by `zshrc` |
| `completion.zsh` | loaded last, after `compinit` |

Machine-specific files end in `.local` and stay out of git.

## Rules

1. `script/link` only links. It never installs anything.
2. Install apps by hand when a real task needs one. Add a line with *why* to `Brewfile` (shared) or `Brewfile.local` (this machine). Keep them exact.
3. No frameworks. Nothing work-related or secret in git.
4. Personal GitHub is the source of truth. The work laptop pulls, never pushes.

## New machine

```sh
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"   # skip "Next steps"
eval "$(/opt/homebrew/bin/brew shellenv)"
git clone https://github.com/antonwallstedt/dotfiles ~/Developer/antonwallstedt/dotfiles
cd ~/Developer/antonwallstedt/dotfiles
script/link
cp git/config.local.example ~/.config/git/config.local   # fill in
cp ssh/config.local.example ~/.ssh/config.local          # personal Mac only
brew bundle                                              # after reviewing Brewfile
macos/defaults.sh                                        # then work through macos/checklist.md
```

## Drift

```sh
brew bundle check     # anything in Brewfile not installed?
brew bundle cleanup   # anything installed that isn't in Brewfile? (--force removes)
```

## Later

- Linux: chezmoi or `mise bootstrap` for linking.
- `mise bootstrap` once it has settled: packages, links and macOS defaults in one command.
