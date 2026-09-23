#!/usr/bin/env bash
set -euo pipefail

repo_url="${DOTFILES_REPO_URL:-https://github.com/ranveersequeira/dotfiles.git}"
repo_dir="${DOTFILES_DIR:-$HOME/dotfiles}"
brewfile="$repo_dir/Brewfile"
# Which third-party Homebrew taps/packages to trust before `brew bundle`:
#   ask      - prompt (default when a terminal is available)
#   brewfile - only entries marked `trusted: true` in the Brewfile
#   all      - every tap listed in the Brewfile
#   none     - skip; untrusted taps will fail to load
trust_mode="${DOTFILES_TRUST:-ask}"

usage() {
  cat <<EOF
Usage: bootstrap.sh [--trust=ask|brewfile|all|none]

Environment: DOTFILES_REPO_URL, DOTFILES_DIR, DOTFILES_TRUST
EOF
}

for arg in "$@"; do
  case "$arg" in
    --trust=*) trust_mode="${arg#--trust=}" ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$arg" >&2; usage >&2; exit 1 ;;
  esac
done

case "$trust_mode" in
  ask|brewfile|all|none) ;;
  *) printf 'Invalid trust mode: %s\n' "$trust_mode" >&2; usage >&2; exit 1 ;;
esac

log() {
  printf '\n==> %s\n' "$*"
}

warn() {
  printf 'warning: %s\n' "$*" >&2
}

if [[ "$(uname -s)" != "Darwin" ]]; then
  printf 'This bootstrap is for macOS only.\n' >&2
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  log "Installing Homebrew"
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

if ! command -v git >/dev/null 2>&1; then
  log "Installing Git"
  brew install git
fi

if [[ -d "$repo_dir/.git" ]]; then
  log "Updating dotfiles repo"
  git -C "$repo_dir" pull --ff-only
elif [[ -e "$repo_dir" ]]; then
  printf '%s exists but is not a Git checkout. Move it away or set DOTFILES_DIR.\n' "$repo_dir" >&2
  exit 1
else
  log "Cloning dotfiles repo"
  git clone "$repo_url" "$repo_dir"
fi

brewfile_entries() {
  # Print the quoted names of Brewfile lines of kind $1, optionally only trusted ones.
  local kind="$1" trusted_only="${2:-}"
  local pattern="^${kind} \""
  [[ -n "$trusted_only" ]] && pattern="${pattern}.*trusted: *true"
  grep -E "$pattern" "$brewfile" | sed -E 's/^[a-z]+ "([^"]+)".*/\1/' || true
}

trust_packages() {
  local mode="$1" name

  if [[ "$mode" == "ask" ]]; then
    if [[ -r /dev/tty ]]; then
      printf '\nThird-party taps in Brewfile:\n'
      brewfile_entries tap | sed 's/^/  /'
      printf '\nTrust which Homebrew taps/packages?\n'
      printf '  [b] only entries marked trusted in Brewfile (default)\n'
      printf '  [a] all taps listed in Brewfile\n'
      printf '  [n] none\n> '
      read -r reply </dev/tty || reply=""
      case "$reply" in
        a|A) mode=all ;;
        n|N) mode=none ;;
        *) mode=brewfile ;;
      esac
    else
      mode=brewfile
    fi
  fi

  case "$mode" in
    none)
      warn "Skipping brew trust; packages from untrusted taps may fail to install"
      return
      ;;
    all)
      log "Trusting all Brewfile taps"
      while IFS= read -r name; do
        [[ -n "$name" ]] && brew trust --tap "$name"
      done < <(brewfile_entries tap)
      ;;
    brewfile)
      log "Trusting Brewfile entries marked trusted"
      while IFS= read -r name; do
        [[ -n "$name" ]] && brew trust --tap "$name"
      done < <(brewfile_entries tap trusted)
      ;;
  esac

  # Individually trusted packages are honored in every mode except none.
  while IFS= read -r name; do
    [[ -n "$name" ]] && brew trust --formula "$name"
  done < <(brewfile_entries brew trusted)
  while IFS= read -r name; do
    [[ -n "$name" ]] && brew trust --cask "$name"
  done < <(brewfile_entries cask trusted)
}

log "Installing Homebrew packages"
brew update
trust_packages "$trust_mode"
brew bundle --file "$brewfile"

if ! command -v chezmoi >/dev/null 2>&1; then
  log "Installing chezmoi"
  brew install chezmoi
fi

log "Installing Zap for Zsh plugins"
zap_dir="${XDG_DATA_HOME:-$HOME/.local/share}/zap"
if [[ -d "$zap_dir/.git" ]]; then
  git -C "$zap_dir" pull --ff-only || warn "Could not update Zap"
elif [[ ! -e "$zap_dir" ]]; then
  git clone --depth 1 https://github.com/zap-zsh/zap.git "$zap_dir"
else
  warn "$zap_dir exists but is not a Git checkout; leaving it untouched"
fi

if ! command -v bun >/dev/null 2>&1; then
  log "Installing Bun"
  curl -fsSL https://bun.sh/install | bash
fi

log "Installing tmux plugin manager"
tpm_dir="$HOME/.tmux/plugins/tpm"
if [[ -d "$tpm_dir/.git" ]]; then
  git -C "$tpm_dir" pull --ff-only || warn "Could not update TPM"
elif [[ ! -e "$tpm_dir" ]]; then
  git clone https://github.com/tmux-plugins/tpm "$tpm_dir"
else
  warn "$tpm_dir exists but is not a Git checkout; leaving it untouched"
fi

log "Applying chezmoi dotfiles"
chezmoi init --source "$repo_dir"
chezmoi apply --source "$repo_dir"
git -C "$repo_dir" config core.hooksPath .githooks

if [[ -x "$tpm_dir/bin/install_plugins" ]] && command -v tmux >/dev/null 2>&1; then
  log "Installing tmux plugins"
  "$tpm_dir/bin/install_plugins" || warn "tmux plugin install failed; open tmux and press prefix + I"
fi

if command -v nvim >/dev/null 2>&1; then
  log "Syncing Neovim plugins"
  nvim --headless "+Lazy! sync" +qa || warn "Neovim plugin sync failed; run nvim and let Lazy retry"
fi

log "Done"
