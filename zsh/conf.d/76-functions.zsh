# Functions: dotfile-link health check, mkcd, tre.

# Check that every live config symlink still points into this repo. Moving or
# renaming the clone breaks all of them at once, and silently: each tool falls
# back to its defaults. `dotlinks --fix` re-points only links that are already
# symlinks. It never replaces a real file or directory.
dotlinks() {
  local -A links=(
    ~/.config/tmux/tmux.conf  tmux/tmux.conf
    ~/.config/starship.toml   starship/starship.toml
  )
  if [[ $_os == macos ]]; then
    links+=(
      ~/.zshrc                                 zsh/.zshrc
      ~/.zprofile                              zsh/.zprofile
      ~/.zshenv                                zsh/.zshenv
      ~/.config/ghostty                        ghostty
    )
  else
    links+=(
      ~/.config/mpv mpv
    )
  fi
  local fix=0 link want have bad=0
  [[ $1 == --fix ]] && fix=1
  for link in ${(ko)links}; do
    want="$DOTFILES/${links[$link]}"
    have=""
    [[ -L $link ]] && have="$(readlink "$link")"
    if [[ -z $have ]]; then
      print -P "%F{yellow}NOT LINKED%f  ${link/#$HOME/~}"; (( bad++ ))
    elif [[ $have != $want ]]; then
      print -P "%F{red}WRONG%f       ${link/#$HOME/~} → $have"; (( bad++ ))
      (( fix )) && ln -sfn "$want" "$link" && print "  fixed → $want"
    elif [[ ! -e $link ]]; then
      print -P "%F{red}BROKEN%f      ${link/#$HOME/~} → $have"; (( bad++ ))
    else
      print -P "%F{green}ok%f          ${link/#$HOME/~}"
    fi
  done
  (( bad && ! fix )) && print "\n$bad problem(s). Run 'dotlinks --fix' to repair WRONG links."
  return $(( bad > 0 ))
}

mkcd() { command mkdir -p -- "$1" && cd -- "$1" }
tre()  { eza --icons --tree --level="${1:-2}" "${@:2}" }
