# ~/.zprofile
# Runs once for each new terminal tab and tmux window. It only sets PATH, the
# list of folders where commands are found. Your own scripts win, then Homebrew,
# then macOS.

typeset -U path PATH                   # never list a folder twice
path=(~/.local/bin(N) ~/bin(N) /opt/homebrew/{bin,sbin}(N) $path)
export PATH
