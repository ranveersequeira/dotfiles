<h1 align="center">dotfiles</h1>

<p align="center">
  <b>A keyboard-first macOS setup: AeroSpace · Ghostty · tmux · Neovim · Claude Code</b><br/>
  One command to set up a new Mac. Gruvbox everywhere. Managed with chezmoi.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-Apple_Silicon-ebdbb2?style=flat-square&logo=apple&logoColor=white&labelColor=282828" />
  <a href="https://nikitabobko.github.io/AeroSpace/guide"><img src="https://img.shields.io/badge/WM-AeroSpace-d3869b?style=flat-square&labelColor=282828" /></a>
  <a href="https://ghostty.org/"><img src="https://img.shields.io/badge/terminal-Ghostty-83a598?style=flat-square&labelColor=282828" /></a>
  <a href="https://github.com/tmux/tmux"><img src="https://img.shields.io/badge/tmux-TPM-fabd2f?style=flat-square&logo=tmux&logoColor=white&labelColor=282828" /></a>
  <a href="https://www.lazyvim.org/"><img src="https://img.shields.io/badge/Neovim-LazyVim-8ec07c?style=flat-square&logo=neovim&logoColor=white&labelColor=282828" /></a>
  <a href="https://docs.anthropic.com/en/docs/claude-code"><img src="https://img.shields.io/badge/AI-Claude_Code-fe8019?style=flat-square&labelColor=282828" /></a>
  <a href="https://www.chezmoi.io/"><img src="https://img.shields.io/badge/managed_with-chezmoi-b8bb26?style=flat-square&labelColor=282828" /></a>
</p>

<p align="center">
  <img src="./assets/workflow.gif" alt="tmux and Neovim workflow" width="49%" />
  <img src="./assets/shell.gif" alt="zsh shell" width="49%" />
</p>

---

## Install

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ranveersequeira/dotfiles/main/scripts/bootstrap.sh)"
```

This installs Homebrew and everything in the `Brewfile`, clones this repo to `~/dotfiles`, and applies the configs with chezmoi. It also sets up the tmux and Neovim plugins.

<details>
<summary>Options: install location and Homebrew tap trust</summary>

<br/>

```sh
DOTFILES_DIR="$HOME/src/dotfiles" ./scripts/bootstrap.sh   # clone somewhere else
./scripts/bootstrap.sh --trust=brewfile                    # or DOTFILES_TRUST=brewfile
```

| `--trust=` | What gets trusted before `brew bundle` |
| --- | --- |
| `ask` (default) | Asks you. Without a terminal it falls back to `brewfile`. |
| `brewfile` | Only the entries marked `trusted: true`. |
| `all` | Every tap in the Brewfile. |
| `none` | Nothing. Packages from untrusted taps won't install. |

</details>

---

## How it fits together

Each layer has its own modifier key, so no shortcut gets caught by the wrong layer.

```text
┌─────────────────────────────────────────────────────────────┐
│ AeroSpace      windows & workspaces              Alt + …    │
│ ┌─────────────────────────────────────────────────────────┐ │
│ │ Ghostty      starts straight into tmux                  │ │
│ │ ┌─────────────────────────────────────────────────────┐ │ │
│ │ │ tmux       sessions & panes      Ctrl-a · Ctrl-hjkl │ │ │
│ │ │ ┌──────────────────────┐ ┌────────────────────────┐ │ │ │
│ │ │ │ Claude Code          │ │ Neovim         Space … │ │ │ │
│ │ │ │ /ide ◄── diffs ──────┼─┼─► claudecode.nvim      │ │ │ │
│ │ │ └──────────────────────┘ └────────────────────────┘ │ │ │
│ │ └─────────────────────────────────────────────────────┘ │ │
│ └─────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

**Typical flow:** `w switch -c my-feature` creates a git worktree. It opens a tmux session for it with Claude on the left and Neovim on the right. Run `/ide` in Claude so its edits open as diffs in Neovim.

---

## Keybindings

<details open>
<summary><b>AeroSpace</b>: windows and workspaces</summary>

<br/>

| Keys | Action |
| --- | --- |
| `Alt h/j/k/l` | Focus window |
| `Alt Shift h/j/k/l` | Move window |
| `Alt 1…0` · `Alt Shift 1…0` | Go to workspace · send window to workspace |
| `` Alt ` `` | Back to previous workspace |
| `Alt Enter` | New Ghostty window (works from any app) |
| `Alt b` | New Chrome window |
| `Alt /` · `Alt ,` | Tiles · accordion layout |
| `Alt f` · `Alt Shift f` | Float · tile |
| `Alt -` · `Alt =` | Shrink · grow |
| `Alt r` then `h/j/k/l` | Resize mode (`Esc` to leave) |
| `Alt Shift Tab` | Move workspace to next monitor |
| `Alt Shift ;` | Service mode: `r` reload · `f` flatten · `Backspace` close others |

Chrome opens on workspace **1**, Ghostty on **2**, Slack on **3**. A yellow border ([JankyBorders](https://github.com/FelixKratz/JankyBorders)) marks the focused window.

</details>

<details open>
<summary><b>tmux</b>: prefix is <code>Ctrl-a</code></summary>

<br/>

| Keys | Action |
| --- | --- |
| `Ctrl h/j/k/l` | Move between tmux panes **and** Neovim splits |
| `Ctrl \` · `Ctrl Space` | Last pane |
| `prefix s` | Session picker (sesh + zoxide) |
| `prefix C` | New window: Claude left, Neovim right |
| `prefix /` · `prefix ,` | Split left/right · top/bottom |
| `prefix z` | Zoom pane |
| `prefix N` | Next layout |
| `prefix ←↓↑→` | Resize by 2 (with `Ctrl`: by 10) |
| `prefix Ctrl-p` · `prefix Ctrl-n` | Previous · next window |
| `prefix p` | Floating scratch pane |
| `prefix Space` | Hint-copy text on screen (thumbs) |
| `prefix u` | Open a URL from the pane |
| `prefix t` · `prefix x` | New named session · kill session |
| `prefix [` then `v` / `y` | Copy mode, select, copy to clipboard |
| `prefix r` | Reload config |

Plugins: tpm · tmux-yank · tmux-thumbs · tmux-fzf-url · tmux-floax · vim-tmux-navigator · tmux-notify

</details>

<details open>
<summary><b>Neovim</b>: LazyVim, leader is <code>Space</code></summary>

<br/>

| Keys | Action |
| --- | --- |
| `Space e` | File explorer |
| `Space ff` · `Space fg` | Find file · grep |
| `Space /` | Toggle comment |
| `Space w` · `Space x` | Save · close buffer |
| `Space wf` | Format file |
| `Space h` | Clear search highlight |
| `Space j` · `Space k` | Down · up 10 lines |
| `Alt d` · `Alt u` | Half page down · up, centred |
| `]e` `[e` · `]w` `[w` | Next/previous error · warning |
| `Space xd` · `Space xq` | Buffer · workspace diagnostics |
| `Space ab` | Add file to Claude |
| `Space as` | Send selection to Claude (visual mode) |
| `Space aa` · `Space ad` | Accept · reject Claude's diff |

</details>

<details>
<summary><b>Ghostty</b></summary>

<br/>

| Keys | Action |
| --- | --- |
| `Alt Shift Enter` | New tab |
| `Cmd k` | Clear screen |
| `Shift Enter` | Newline in Claude Code (passed through tmux) |

New windows attach to the tmux session for the current directory (`~/.local/bin/tmux-auto-session`).

</details>

<details>
<summary><b>Shell</b>: zsh in vi mode (<code>jj</code> to escape)</summary>

<br/>

| Command | Does |
| --- | --- |
| `w …` | `wt …` (worktrunk), then `tw` |
| `tw` | Open or switch to the tmux session for this repo (Claude + Neovim) |
| `cl` | Claude Code |
| `gg` | lazygit |
| `ls` · `l` · `lt` | eza · long + hidden · tree |
| `cat` | bat |
| `gcb` · `gp` · `gwa` · `gwl` | checkout · pull · worktree add · worktree list |
| `npm` · `nr` | pnpm · pnpm run |
| `dcb` · `dcu` · `dcl` | docker-compose build · up · logs |
| `http` | xh |
| `fkport 3000` | Kill whatever is listening on a port |
| `..` … `......` | Up 1–5 directories |

</details>

---

## What's in here

| File | Goes to |
| --- | --- |
| `dot_aerospace.toml` | `~/.aerospace.toml` |
| `dot_config/ghostty/config` | `~/.config/ghostty/config` |
| `dot_tmux.conf` | `~/.tmux.conf` |
| `dot_config/tmux/scripts/` | `~/.config/tmux/scripts/` (calendar in status bar) |
| `dot_config/nvim/` | `~/.config/nvim/` |
| `dot_config/television/` | `~/.config/television/` |
| `dot_zshrc` | `~/.zshrc` |
| `Brewfile` | Every Homebrew package, cask and font |
| `scripts/bootstrap.sh` | The install script |
| `.githooks/` | Runs `chezmoi apply` after each commit, merge and checkout |
| `assets/` | README GIFs and their recording scripts (not applied) |

Secrets live in `~/.config/secrets/env`, which the shell loads and this repo never tracks. Git identity isn't managed here either.

---

## Everyday commands

```sh
chezmoi diff                      # what would change in $HOME
chezmoi re-add ~/.tmux.conf       # pull a live edit back into the repo
chezmoi apply                     # push the repo to $HOME
brew bundle --file ~/dotfiles/Brewfile                 # install missing packages
brew bundle dump --file ~/dotfiles/Brewfile --force    # snapshot what's installed
```

<details>
<summary>Re-recording the GIFs</summary>

<br/>

```sh
brew install vhs && scripts/record-demos.sh
```

The scripts in `assets/tapes/` load the real config with an empty shell history. They use a private tmux socket so your sessions aren't touched, and they swap the calendar for a clock so meeting names stay out of the GIFs.

</details>
