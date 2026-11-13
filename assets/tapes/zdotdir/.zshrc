# Demo-only shell: real config, empty history (keeps autosuggestions from leaking past commands).
source "$HOME/.zshrc"
fc -p /dev/null
unset HISTFILE
