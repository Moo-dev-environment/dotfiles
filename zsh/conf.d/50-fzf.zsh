# fzf: env + key bindings (Ctrl-T files, Ctrl-R history, Alt-C cd, `**<Tab>`).
# Loads AFTER 40-keybindings (fzf captures the existing ^I binding as
# fzf_default_completion) and after compinit (completion.zsh wraps it).

if command -v fzf &>/dev/null; then
  _fzf_clip=''
  command -v pbcopy &>/dev/null && _fzf_clip='pbcopy'

  if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
  else
    export FZF_DEFAULT_COMMAND='find . -type f -not -path "*/\.git/*"'
  fi

  # Bind values containing pipes/parens MUST be single-quoted in the
  # final string — otherwise fzf bails with "invalid command line string".
  _fzf_yank_bind=""
  [[ -n $_fzf_clip ]] && _fzf_yank_bind="--bind=ctrl-y:'execute-silent(echo {+} | $_fzf_clip)'"

  export FZF_DEFAULT_OPTS="
    --height=50%
    --layout=reverse
    --border=rounded
    --info=inline
    --prompt='❯ '
    --pointer=▶
    --marker=✓
    --bind=ctrl-/:toggle-preview
    --bind=ctrl-u:preview-half-page-up
    --bind=ctrl-d:preview-half-page-down
    --bind=ctrl-a:select-all
    $_fzf_yank_bind
    --bind=?:toggle-preview
    --color=bg+:#283457,bg:#1a1b26,spinner:#bb9af7,hl:#7aa2f7
    --color=fg:#c0caf5,header:#7aa2f7,info:#bb9af7,pointer:#7dcfff
    --color=marker:#9ece6a,fg+:#c0caf5,prompt:#bb9af7,hl+:#7aa2f7
    --color=border:#283457"

  command -v bat &>/dev/null && export FZF_CTRL_T_OPTS="
    --preview='bat --color=always --line-range :200 {}'
    --preview-window=right:55%:wrap"

  _fzf_history_yank_bind=""
  [[ -n $_fzf_clip ]] && \
    _fzf_history_yank_bind="--bind=ctrl-y:'execute-silent(echo -n {2..} | $_fzf_clip)+abort'"

  export FZF_CTRL_R_OPTS="
    --preview='echo {}'
    --preview-window=down:3:wrap
    $_fzf_history_yank_bind"

  if command -v eza &>/dev/null; then
    export FZF_ALT_C_OPTS="
      --preview='eza --icons --tree --level=2 --color=always {}'
      --preview-window=right:45%"
  fi

  unset _fzf_yank_bind _fzf_history_yank_bind _fzf_clip
  eval "$(fzf --zsh)"
fi
