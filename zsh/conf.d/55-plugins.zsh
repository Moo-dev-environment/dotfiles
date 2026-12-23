# Plugins (Homebrew, sourced directly — no plugin manager).
# Order: autosuggestions → syntax-highlighting (highlighting loads after, per its docs).

_zsh_share=/opt/homebrew/share

if [[ -f $_zsh_share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source $_zsh_share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#565f89,underline"
  bindkey '^f'  autosuggest-accept
  bindkey '^]'  autosuggest-accept
  bindkey '^ '  autosuggest-accept
  bindkey '^[l' forward-word
fi

if [[ -f $_zsh_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source $_zsh_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
  ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=cyan,bold'
  ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=green,underline'
  ZSH_HIGHLIGHT_STYLES[global-alias]='fg=blue,bold'
  ZSH_HIGHLIGHT_STYLES[command]='fg=green,bold'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[function]='fg=blue'
  ZSH_HIGHLIGHT_STYLES[path]='fg=white,underline'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=#565f89'
  ZSH_HIGHLIGHT_STYLES[redirection]='fg=magenta'
  ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=cyan'
fi
unset _zsh_share

# Up/Down: prefix-match history with zsh's built-in widgets (replaces the
# zsh-history-substring-search plugin — same job, nothing to load).
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^P'   up-line-or-beginning-search
bindkey '^N'   down-line-or-beginning-search
