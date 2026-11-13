# Render with: scripts/record-demos.sh
# Loads your real ~/.zshrc with an empty history (see assets/tapes/zdotdir/.zshrc).
Output assets/shell.gif

Set Shell zsh
Set FontFamily "JetBrainsMono Nerd Font"
Set FontSize 15
Set Width 1200
Set Height 680
Set Padding 18
Set Theme "GruvboxDarkHard"
Set TypingSpeed 45ms
Set WindowBar Colorful

Hide
Type "export ZDOTDIR=$PWD/assets/tapes/zdotdir && exec zsh" Enter
Sleep 2s
Type "clear" Enter
Sleep 3s
Show

Type "ls" Sleep 300ms Enter
Sleep 2s

Type "ltree dot_config/nvim/lua" Sleep 300ms Enter
Sleep 3s

Type "clear" Enter
Type "cat --paging=never -r 1:24 dot_wezterm.lua" Sleep 300ms Enter
Sleep 4s

Type "clear" Enter
Type "tv files" Sleep 300ms Enter
Sleep 2s
Type@120ms "aerospace" Sleep 2s
Down Sleep 1s
Escape Sleep 1s
