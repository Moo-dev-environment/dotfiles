# Aliases — only what is actually used (pruned from 45 by shell-history usage).

alias ..='cd ..'
alias ...='cd ../..'
alias -- -='cd -'

if command -v eza &>/dev/null; then
  alias ls='eza --group-directories-first --icons=auto'
  alias la='eza -lah --git --group-directories-first --icons=auto'
  alias lt='eza --tree --level=2 --long --icons --git'
  alias lta='eza --tree --level=2 --long --icons --git -a'
fi
command -v bat &>/dev/null && alias cat='bat --paging=never'

# Non-interactive on purpose: never prompt (hangs Claude/cloud sessions). -f = force, -v = verbose.
alias mkdir='mkdir -pv'
alias cp='cp -fv'
alias mv='mv -fv'
alias rm='rm -fv'

alias pip='pip3'

alias reload='source ~/.zshrc && echo "✓ zshrc reloaded"'
alias dot='cd ${DOTFILES}'
alias ghosttyrc='${EDITOR} ~/.config/ghostty/config'
