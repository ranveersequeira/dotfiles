<h1 align="center">dotfiles</h1>

<p align="center">
  <b>A terminal-first macOS dev environment — Ghostty · tmux · Neovim (LazyVim) · AeroSpace — managed with chezmoi.</b><br/>
  One command to bootstrap a new Mac. Gruvbox everywhere. The mouse is a last resort.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-Apple_Silicon-ebdbb2?style=flat-square&logo=apple&logoColor=white&labelColor=282828" />
  <a href="https://www.chezmoi.io/"><img src="https://img.shields.io/badge/managed_with-chezmoi-b8bb26?style=flat-square&labelColor=282828" /></a>
  <a href="https://www.lazyvim.org/"><img src="https://img.shields.io/badge/Neovim-LazyVim-8ec07c?style=flat-square&logo=neovim&logoColor=white&labelColor=282828" /></a>
  <a href="https://github.com/tmux/tmux"><img src="https://img.shields.io/badge/tmux-TPM-fabd2f?style=flat-square&logo=tmux&logoColor=white&labelColor=282828" /></a>
  <a href="https://ghostty.org/"><img src="https://img.shields.io/badge/terminal-Ghostty_%7C_WezTerm-83a598?style=flat-square&labelColor=282828" /></a>
  <a href="https://github.com/nikitabobko/AeroSpace"><img src="https://img.shields.io/badge/WM-AeroSpace-d3869b?style=flat-square&labelColor=282828" /></a>
  <img src="https://img.shields.io/badge/theme-Gruvbox-fe8019?style=flat-square&labelColor=282828" />
  <img src="https://img.shields.io/github/last-commit/ranveersequeira/dotfiles?style=flat-square&labelColor=282828&color=a89984" />
</p>

## Demo

**tmux + Neovim** — LazyVim file picker, tmux splits (`prefix /` and `prefix ,`), zoom (`prefix z`), and seamless `Ctrl+h/j/k/l` navigation between Neovim and tmux panes:

<p align="center"><img src="./assets/workflow.gif" alt="tmux and Neovim workflow demo" width="900" /></p>

**Shell** — zap prompt with git status, `eza` listings and trees, `bat` previews, and Television fuzzy finding:

<p align="center"><img src="./assets/shell.gif" alt="zsh shell demo" width="900" /></p>

<sub>Both demos are recorded with <a href="https://github.com/charmbracelet/vhs">vhs</a> from the real config in this repo — see <a href="#recording-the-demos">Recording the demos</a>.</sub>

## Contents

- [One-command setup](#one-command-setup)
- [What is managed](#what-is-managed)
- [Repo layout](#repo-layout)
- [Keybinding cheatsheet](#keybinding-cheatsheet)
- [Shell aliases](#shell-aliases)
- [Homebrew packages](#homebrew-packages)
- [Tooling choices](#tooling-choices)
- [Common commands](#common-commands)
- [Recording the demos](#recording-the-demos)
- [Notes](#notes)

## About

Personal macOS development environment managed with
[chezmoi](https://www.chezmoi.io/). This repository is the source state for the
files that should be reproducible across machines.

Git identity and global Git configuration are intentionally not managed here.
Keep those values machine-local or add them through a private/secrets flow.

## One-command setup

On a new macOS machine, run:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ranveersequeira/dotfiles/main/scripts/bootstrap.sh)"
```

The bootstrap script installs Homebrew if needed, clones or updates this repo at
`~/dotfiles`, installs the packages in `Brewfile`, installs Zap/Bun/TPM support
referenced by the shell and tmux config, initializes chezmoi, applies the
dotfiles, enables this repo's Git hooks, and attempts a first Neovim plugin
sync.

If the repo should live somewhere else, override the location:

```sh
DOTFILES_DIR="$HOME/src/dotfiles" /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ranveersequeira/dotfiles/main/scripts/bootstrap.sh)"
```

### Trusting third-party taps

Homebrew only loads formulae and casks from non-official taps once they are
trusted (`brew trust`). Before `brew bundle` runs, the bootstrap asks which
taps and packages to trust:

| Mode | What gets trusted |
| --- | --- |
| `ask` (default) | Prompt on the terminal; falls back to `brewfile` when there is no TTY. |
| `brewfile` | Only taps, formulae, and casks marked `trusted: true` in `Brewfile`. |
| `all` | Every tap listed in `Brewfile`, plus the individually trusted packages. |
| `none` | Nothing; packages from untrusted taps will fail to install. |

Pick a mode up front with a flag or `DOTFILES_TRUST`:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ranveersequeira/dotfiles/main/scripts/bootstrap.sh)" _ --trust=all
DOTFILES_TRUST=brewfile ~/dotfiles/scripts/bootstrap.sh
```

Check or adjust trust later with `brew trust --json=v1`, `brew trust --tap <tap>`,
and `brew untrust --tap <tap>`.

## What is managed

| Source file | Target | Why it is here | Docs |
| --- | --- | --- | --- |
| `dot_zshrc` | `~/.zshrc` | Shell startup, PATH setup, plugin loading, completions, aliases, editor defaults, and local tool integrations. | [Zsh](https://zsh.sourceforge.io/Doc/) |
| `dot_tmux.conf` | `~/.tmux.conf` | tmux prefix, vi-style copy mode, pane/window bindings, status line, and TPM plugins. | [tmux](https://man7.org/linux/man-pages/man1/tmux.1.html), [TPM](https://github.com/tmux-plugins/tpm) |
| `dot_wezterm.lua` | `~/.wezterm.lua` | WezTerm terminal theme, font, tmux auto-session startup, tab/pane bindings, and link handling. | [WezTerm](https://wezfurlong.org/wezterm/config/files.html) |
| `dot_config/ghostty/config` | `~/.config/ghostty/config` | Ghostty terminal font, Gruvbox theme, macOS window behavior, keybinds, and terminal env. | [Ghostty](https://ghostty.org/docs/config) |
| `dot_config/nvim/` | `~/.config/nvim/` | Neovim setup based on LazyVim, including plugin lockfiles and editor configuration. | [Neovim](https://neovim.io/doc/), [LazyVim](https://www.lazyvim.org/) |
| `dot_config/opencode/opencode.jsonc` | `~/.config/opencode/opencode.jsonc` | OpenCode provider/model configuration, currently restricted to NVIDIA through `NVIDIA_API_KEY`. | [OpenCode config](https://opencode.ai/docs/config/), [OpenCode providers](https://opencode.ai/docs/providers/) |
| `dot_config/television/config.toml` | `~/.config/television/config.toml` | Television UI, Gruvbox theme, keybindings, history, and shell channel preferences. | [Television configuration](https://alexpasmantier.github.io/television/user-guide/configuration/) |
| `dot_aerospace.toml` | `~/.aerospace.toml` | AeroSpace tiling window manager layout, workspace, monitor, and movement bindings. | [AeroSpace](https://nikitabobko.github.io/AeroSpace/guide) |
| `dot_config/tmux/scripts/` | `~/.config/tmux/scripts/` | Small tmux helper scripts, including calendar/status integration. | [tmux status line](https://man7.org/linux/man-pages/man1/tmux.1.html#STATUS_LINE) |
| `.chezmoi.toml.tmpl` | chezmoi config template | Keeps chezmoi pointed at this source directory. | [chezmoi config](https://www.chezmoi.io/reference/configuration-file/) |
| `.chezmoiignore` | chezmoi ignore rules | Keeps repo-only files like this README and local hooks out of the applied home state. | [chezmoi ignore](https://www.chezmoi.io/reference/special-files/chezmoiignore/) |
| `.githooks/` | repo hooks | Applies the source state after commits, merges, and checkouts in this repo. | [Git hooks](https://git-scm.com/docs/githooks) |
| `Brewfile` | Homebrew bundle | Recreates the installed CLI/app/font package set with `brew bundle`. | [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile) |
| `scripts/bootstrap.sh` | setup entry point | Automates Homebrew, package install, chezmoi init/apply, and first-run plugin setup. | [Homebrew install](https://brew.sh/), [chezmoi init](https://www.chezmoi.io/reference/commands/init/) |

## Repo layout

```text
.
├── Brewfile                     # brew bundle snapshot (formulae, casks, taps, go/cargo/npm tools)
├── dot_zshrc                    # → ~/.zshrc
├── dot_tmux.conf                # → ~/.tmux.conf
├── dot_wezterm.lua              # → ~/.wezterm.lua
├── dot_aerospace.toml           # → ~/.aerospace.toml
├── dot_config/
│   ├── ghostty/config           # → ~/.config/ghostty/config
│   ├── nvim/                    # → ~/.config/nvim (LazyVim)
│   ├── opencode/opencode.jsonc  # → ~/.config/opencode/opencode.jsonc
│   ├── television/config.toml   # → ~/.config/television/config.toml
│   └── tmux/scripts/            # → ~/.config/tmux/scripts (status-line helpers)
├── scripts/
│   ├── bootstrap.sh             # one-command machine setup
│   └── record-demos.sh          # re-render the README GIFs with vhs
├── assets/                      # README demo GIFs + vhs tapes (not applied to $HOME)
└── .githooks/                   # chezmoi apply after commit / merge / checkout
```

## Keybinding cheatsheet

### tmux

Prefix is **`Ctrl+\`** (secondary prefix **`Ctrl+a`**).

| Keys | Action |
| --- | --- |
| `prefix /` | Split pane left/right |
| `prefix ,` | Split pane top/bottom |
| `prefix z` | Zoom / unzoom pane |
| `Ctrl+h/j/k/l` | Move between tmux panes **and** Neovim splits (vim-tmux-navigator) |
| `Ctrl+Space` | Jump to the previous pane |
| `prefix ←↓↑→` / `prefix Ctrl+←↓↑→` | Resize pane by 2 / 10 cells (repeatable) |
| `prefix Space` | Cycle layouts |
| `prefix Alt+1…5` | even-horizontal · even-vertical · main-horizontal · main-vertical · tiled |
| `prefix o` | Session picker with zoxide (tmux-sessionx) |
| `prefix p` | Floating scratch pane (tmux-floax) |
| `prefix t` | New named session |
| `prefix x` | Kill session (with confirmation) |
| `prefix [` then `v` / `y` | Copy mode → begin selection → yank to macOS clipboard |
| `prefix r` | Reload `~/.tmux.conf` |

Plugins: tpm, tmux-sensible, tmux-yank, tmux-thumbs, tmux-fzf, tmux-fzf-url, tmux-sessionx, tmux-floax,
vim-tmux-navigator, tmux-notify.

### AeroSpace

| Keys | Action |
| --- | --- |
| `Alt+h/j/k/l` | Focus window left/down/up/right |
| `Alt+Shift+h/j/k/l` | Move window left/down/up/right |
| `Alt+1…0` | Switch to workspace 1–10 |
| `Alt+Shift+1…0` | Move window to workspace 1–10 |
| `Alt+/` | Tiles layout (toggle horizontal/vertical) |
| `Alt+,` | Accordion layout (toggle horizontal/vertical) |
| `Alt+f` / `Alt+Shift+f` | Floating / tiling |
| `Alt+-` / `Alt+=` | Shrink / grow window |
| `` Alt+` `` | Back-and-forth between last two workspaces |
| `Alt+Shift+Tab` | Move workspace to next monitor |
| `Alt+b` | New Google Chrome window |
| `Alt+Shift+;` | Service mode: `r` reload · `f` flatten tree · `Shift+f` toggle floating · `Backspace` close all but current |

Workspace 10 is pinned to the secondary monitor.

### Neovim (on top of LazyVim defaults)

Leader is **`Space`**.

| Keys | Action |
| --- | --- |
| `<leader>/` | Toggle comment (line or selection) |
| `<leader>ff` / `<leader>fg` | Find files / live grep (root dir) |
| `<leader>e` | File explorer |
| `]e` / `[e` | Next / previous **error** |
| `]w` / `[w` | Next / previous **warning** |
| `<leader>xd` / `<leader>xq` | Buffer / workspace diagnostics list |
| `Alt+j` / `Alt+k` (or `<leader>j` / `<leader>k`) | Move 10 lines down / up |
| `Alt+d` / `Alt+u` | Half-page down / up, centered |
| `Ctrl+h/j/k/l` | Move between splits and tmux panes |

Colorscheme: gruvbox. Extra plugins live in `dot_config/nvim/lua/plugins/` (bufferline, neo-tree, snacks,
opencode, tmux-navigator).

### Ghostty

| Keys | Action |
| --- | --- |
| `Alt+Enter` | New window |
| `Alt+Shift+Enter` | New tab |
| `Cmd+k` | Clear screen |

When Ghostty starts, the shell attaches to (or creates) the `main` tmux session automatically.

## Shell aliases

Zsh runs in **vi mode** (`jj` → normal mode, block/beam cursor per mode).

| Alias | Expands to |
| --- | --- |
| `ls` · `l` · `lt` · `ltree` | `eza` with icons + git status (`l` long + hidden, `lt`/`ltree` 2-level tree) |
| `cat` | `bat` |
| `gg` | `lazygit` |
| `gcb` · `gnb` · `gcm` · `gp` | checkout · checkout -b · commit -m · pull |
| `gwa` · `gwr` · `gwl` | git worktree add · remove · list |
| `tw` | Attach to (or create) a tmux session named after the current repo — git repos open with a side-by-side split |
| `w` | `wt …` (worktrunk) then `tw` — create/switch a worktree and land in its tmux session |
| `fkport <port>` | Kill whatever is listening on a TCP port |
| `npm` · `nr` · `rnpm` | `pnpm` · `pnpm run` · the real `npm` |
| `dcb` · `dcu` · `dcl` | docker-compose build · up · logs |
| `ks` · `trn` · `trw` | tmux kill-session · rename-session · rename-window |
| `cx` · `cl` | Codex / Claude Code (permission prompts disabled — use with care) |
| `http` | `xh` |
| `..` … `......` | Go up 1–5 directories |

## Homebrew packages

`Brewfile` is the installable package snapshot. Reinstall everything from it
with:

```sh
brew bundle --file "$HOME/dotfiles/Brewfile"
```

<details>
<summary><b>Formulae</b> captured from this machine</summary>

```text
anomalyco/tap/opencode
atlassian/acli/acli
azure-cli
bat
block-goose-cli
carapace
chezmoi
cloudflared
cmake
colima
direnv
dlvhdr/formulae/diffnav
docker
docker-compose
eza
fastfetch
fd
ffmpeg-full
figlet
fnm
fzf
gcc
gemini-cli
gh
git-delta
glab
glow
go
graphviz
grep
gromgit/brewtils/taproom
httpie
ical-buddy
imagemagick-full
jaq
jless
jmeter
jq
lazygit
lima-additional-guestagents
llmfit
llvm
md5sha1sum
modem-dev/tap/hunk
neovim
pastel
php@8.2
pipx
poppler
python@3.11
python@3.14
resvg
ripgrep
rtk
rust
sesh
sevenzip
superfile
television
tldr
tmux
tree
vite
xh
yazi
zoxide
```

</details>

<details>
<summary><b>Casks</b> captured from this machine</summary>

```text
aerospace
android-platform-tools
bitwarden
boring-notch
bruno
caffeine
charles@4
codex
codexbar
connectiq-sdk-manager
font-fira-code-nerd-font
font-jetbrains-mono-nerd-font
font-symbols-only-nerd-font
gcloud-cli
ghostty
iina
lulu
orbstack
prisma-studio
wezterm
```

</details>

The Brewfile also records Go, Cargo, and npm global tools that Homebrew Bundle
detected: `cclogviewer`, `zoekt-index`, `ast-grep`, `tree-sitter-cli`,
`corepack` and `playwright`.

## Tooling choices

- [chezmoi](https://www.chezmoi.io/) keeps dotfiles declarative and makes it
  easy to diff, apply, and re-add files from `$HOME`.
- [Zap](https://www.zapzsh.com/) loads Zsh plugins without making `.zshrc`
  depend on a large framework.
- [Carapace](https://carapace.sh/) provides cross-shell command completions.
- [fnm](https://github.com/Schniz/fnm), [pnpm](https://pnpm.io/), and
  [Bun](https://bun.sh/docs) cover JavaScript runtime/package workflows.
- [zoxide](https://github.com/ajeetdsouza/zoxide) improves directory jumping.
- [Television](https://github.com/alexpasmantier/television) provides terminal
  fuzzy finding, path completion, and shell history search.
- [eza](https://eza.rocks/) and [bat](https://github.com/sharkdp/bat) replace
  common listing and file preview commands with richer defaults.
- [AeroSpace](https://nikitabobko.github.io/AeroSpace/guide) gives macOS an
  i3-like tiling workflow.
- [OpenCode](https://opencode.ai/docs/) keeps CLI agent provider and model
  defaults in versioned config while loading the API key from the environment.
- [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile) turns the
  installed package set into a repeatable `Brewfile`.

## Common commands

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ranveersequeira/dotfiles/main/scripts/bootstrap.sh)"
brew bundle --file "$HOME/dotfiles/Brewfile"
chezmoi status
chezmoi diff
chezmoi apply
chezmoi edit --apply ~/.tmux.conf
chezmoi re-add ~/.tmux.conf
brew bundle dump --file Brewfile --force
```

The local Git hooks in `.githooks/` run `chezmoi apply --source "$HOME/dotfiles"`
after commits, merges, and checkouts in this repo.

## Recording the demos

The GIFs above are scripted with [vhs](https://github.com/charmbracelet/vhs), so they can be re-rendered
whenever the config changes:

```sh
brew install vhs
scripts/record-demos.sh
```

- `assets/tapes/shell.tape` and `assets/tapes/workflow.tape` drive the recordings.
- They load the real `~/.zshrc` through `assets/tapes/zdotdir/`, which starts with an **empty shell
  history**, so autosuggestions never surface past commands.
- tmux runs on a private socket (`tmux -L vhsdemo`) so your live sessions are untouched, and the
  calendar segment of the status line is replaced with a clock so meeting titles never end up in a GIF.
- `assets/` is in `.chezmoiignore`, so none of this is applied to `$HOME`.

## Notes

Keep machine-local tokens and private values out of managed files. The shell
loads optional secrets from `~/.config/secrets/env`, which should not be tracked
in this repository.
