# Render with: scripts/record-demos.sh
# Runs tmux on a private socket so it never touches your real sessions, and
# replaces the calendar segment in the status line so meeting titles never appear.
Output assets/workflow.gif

Set Shell zsh
Set FontFamily "JetBrainsMono Nerd Font"
Set FontSize 14
Set Width 1280
Set Height 760
Set Padding 12
Set Theme "GruvboxDarkHard"
Set TypingSpeed 50ms
Set WindowBar Colorful

Hide
Type "export ZDOTDIR=$PWD/assets/tapes/zdotdir; tmux -L vhsdemo -f ~/.tmux.conf new -s dotfiles -c $PWD" Enter
Sleep 3s
Type "tmux set -g status-right '#[fg=#282828,bg=#fabd2f,bold] %H:%M '; clear" Enter
Sleep 1s
Show

Type "nvim dot_wezterm.lua" Sleep 300ms Enter
Sleep 4s
Type " ff" Sleep 1.5s
Type@120ms "tmux" Sleep 2s
Enter Sleep 2s

Ctrl+A Type "/" Sleep 2s
Type "ltree dot_config" Sleep 300ms Enter
Sleep 3s

Ctrl+A Type "," Sleep 2s
Type "git --no-pager log --oneline -6" Sleep 300ms Enter
Sleep 3s

Ctrl+A Type "z" Sleep 2.5s
Ctrl+A Type "z" Sleep 1.5s

Ctrl+H Sleep 1s
Type@150ms "jjjjjj" Sleep 2s

Hide
Type ":qa!" Enter
Sleep 500ms
Type "tmux -L vhsdemo kill-server" Enter
