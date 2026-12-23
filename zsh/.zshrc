# ~/.zshrc
# Settings for the shell you type in. The order matters where a comment says so.


# ── AI agents ─────────────────────────────────────────────────────────────────
# ~/.zshenv spots them. They get a plain shell: no prompt, no plugins, no
# look-alike commands, and nothing that can stop to ask a question.
if (( ${+_agent_shell} )); then
  setopt rm_star_silent
  alias cp='cp -f' mv='mv -f' rm='rm -f'
  return 0
fi


# ── Environment ───────────────────────────────────────────────────────────────
# A shell inside another app may have skipped ~/.zprofile.
(( $path[(Ie)/opt/homebrew/bin] )) || source ~/.zprofile

export LANG=en_US.UTF-8
export EDITOR=nvim VISUAL=nvim
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export XDG_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
export XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}

# Reading long text. less keeps colours, skips itself when the text fits on one
# screen, and ignores upper and lower case when you search.
export PAGER=less LESS='-RFi'
if (( $+commands[bat] )); then
  export BAT_THEME='Catppuccin Mocha'
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi

# git diff, show and log -p in colour, with line numbers. n and N jump between files.
if (( $+commands[delta] )); then
  export GIT_PAGER="delta --navigate --line-numbers --hunk-header-style=omit \
--file-style='blue bold' --file-decoration-style='#585b70 ul' \
--minus-style='syntax #34293a' --minus-emph-style='bold syntax #53394c' \
--plus-style='syntax #2c3239' --plus-emph-style='bold syntax #404f4a' \
--line-numbers-left-style='#585b70' --line-numbers-right-style='#585b70' \
--line-numbers-zero-style='#6c7086' --line-numbers-minus-style='#f38ba8' \
--line-numbers-plus-style='#a6e3a1'"
fi

# File colours for ls, eza and Tab: folders yellow, links cyan, programs green,
# archives red, pictures and video magenta, sound blue.
export LS_COLORS='di=33:ln=36:or=31:ex=32:*.zip=31:*.tar=31:*.gz=31:*.xz=31:*.zst=31:*.7z=31:*.rar=31:*.dmg=31:*.jpg=35:*.jpeg=35:*.png=35:*.gif=35:*.webp=35:*.svg=35:*.heic=35:*.mp4=35:*.mov=35:*.mkv=35:*.webm=35:*.mp3=34:*.wav=34:*.m4a=34:*.flac=34:*.ogg=34'
export EZA_COLORS='di=33'

# Apps such as VS Code start a hidden shell only to read the settings above.
[[ -t 0 && -t 1 ]] || return 0


# ── Options and history ───────────────────────────────────────────────────────
setopt auto_cd auto_pushd pushd_ignore_dups pushd_silent
setopt complete_in_word always_to_end
setopt interactive_comments no_beep long_list_jobs
setopt no_hup no_check_jobs            # background jobs survive when you close the window
setopt rm_star_silent                  # rm * doesn't ask

# If nothing matches a * ? or [ ], pass the text on as typed. Links with a ? and
# things like HEAD^ then work without quotes.
setopt no_nomatch

HISTFILE=~/.zsh_history HISTSIZE=200000 SAVEHIST=200000
setopt extended_history share_history hist_fcntl_lock
setopt hist_ignore_all_dups hist_save_no_dups hist_reduce_blanks
setopt hist_ignore_space               # start a command with a space to keep it out of history
setopt hist_verify                     # !! shows the command first, Enter runs it

WORDCHARS=${WORDCHARS//[\/=:]}         # stop at / = and : when moving or deleting by word


# ── Completion (Tab) ──────────────────────────────────────────────────────────
fpath=(/opt/homebrew/share/zsh-completions(N) /opt/homebrew/share/zsh/site-functions(N) $fpath)
autoload -Uz compinit
[[ -d $XDG_CACHE_HOME/zsh ]] || mkdir -p $XDG_CACHE_HOME/zsh
() {
  local dump=$XDG_CACHE_HOME/zsh/zcompdump
  local fresh=($dump(Nmh-20))
  if (( $#fresh )); then
    compinit -C -d $dump               # fast: trust the saved list
  else
    compinit -u -d $dump               # about once a day: look for new commands
    touch $dump
  fi
  [[ $dump.zwc -nt $dump ]] || zcompile $dump &!
}
_comp_options+=(globdots)              # Tab shows hidden files too

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu no         # fzf-tab draws the list
zstyle ':completion:*' sort false
zstyle ':completion:*' group-name ''
zstyle ':completion:*' special-dirs false
zstyle ':completion:*' insert-tab false # Tab on an empty line never types a tab
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path $XDG_CACHE_HOME/zsh
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*:files' ignored-patterns '*.pyc' '*.o' '*~' '.DS_Store'
zstyle ':completion:*:users' ignored-patterns nobody '_*'
zstyle ':completion:*:cd:*' tag-order local-directories directory-stack path-directories


# ── Keys ──────────────────────────────────────────────────────────────────────
bindkey -e
bindkey '^[[1;3D' backward-word        # Option+Left
bindkey '^[[1;3C' forward-word         # Option+Right
bindkey '^[[1;5D' backward-word        # Ctrl+Left
bindkey '^[[1;5C' forward-word         # Ctrl+Right
bindkey '^[[H'    beginning-of-line    # Home
bindkey '^[[F'    end-of-line          # End
bindkey '^[[3~'   delete-char          # Delete
bindkey '^U'      backward-kill-line   # Cmd+Backspace: delete back to the start
bindkey '^[^_'    redo                 # Ctrl+_ is undo
bindkey '^[[Z'    reverse-menu-complete

# Up and Down look for commands that start with what you already typed.
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
for _k in '^[[A' '^[OA' '^P'; do bindkey $_k up-line-or-beginning-search; done
for _k in '^[[B' '^[OB' '^N'; do bindkey $_k down-line-or-beginning-search; done
unset _k

# Shift+Enter starts a new line without running the command.
_new_line() { LBUFFER+=$'\n' }
zle -N _new_line
bindkey '^[[27;2;13~' _new_line
bindkey '^[[13;2u'    _new_line

# Ctrl+Z on an empty line brings back the program you paused with Ctrl+Z.
_back_to_job() { [[ -z $BUFFER && -n $jobstates ]] && { BUFFER=fg; zle accept-line } }
zle -N _back_to_job
bindkey '^Z' _back_to_job

# Ctrl+X Ctrl+E opens the command in nvim. Ctrl+Q sets it aside until the next one is done.
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
bindkey '^Q' push-line-or-edit
stty -ixon                             # let Ctrl+Q and Ctrl+S reach the shell

# Option+' and Option+" put quotes around the current word.
autoload -Uz modify-current-argument
_single_quote_word() { modify-current-argument '${(qq)ARG}' }
_double_quote_word() { modify-current-argument '${(qqq)ARG}' }
zle -N _single_quote_word
zle -N _double_quote_word
bindkey "^['" _single_quote_word
bindkey '^["' _double_quote_word

# A pasted link gets quotes, so a & in it can't cut the command in half.
_paste() {
  local text quotes=${LBUFFER//[^\'\"]}
  zle .bracketed-paste text
  [[ $text == http(s|)://*[\&\?\;\(\)\#\*]* && $text != *[[:space:]\']* ]] &&
    (( $#quotes % 2 == 0 )) && text="'$text'"
  LBUFFER+=$text
}
zle -N bracketed-paste _paste

# Tab on an empty line lists the files here. Set before fzf, which builds on it.
_files_here() { local curcontext=:complete:files_here:; _main_complete _files }
zle -C _list_files complete-word _files_here
_tab() { if [[ -z $BUFFER ]]; then zle _list_files; else zle expand-or-complete; fi }
zle -N _tab
bindkey '^I' _tab


# ── fzf: search as you type ───────────────────────────────────────────────────
# Ctrl+T finds files, Ctrl+R finds old commands, Option+C goes to a folder.
# In the list: Ctrl+/ shows or hides the preview, Ctrl+Y copies.
if (( $+commands[fzf] )); then
  export FZF_DEFAULT_OPTS="
    --height=60% --layout=reverse --border=rounded --info=inline-right
    --prompt='❯ ' --pointer=▌ --marker=✓ --gutter=' ' --scrollbar=▐ --highlight-line
    --color=fg:#cdd6f4,fg+:#cdd6f4,bg:-1,bg+:#313244,hl:#f38ba8,hl+:#f38ba8
    --color=prompt:#89b4fa,pointer:#89b4fa,marker:#a6e3a1,info:#9399b2,spinner:#f5c2e7
    --color=border:#585b70,label:#bac2de,header:#89b4fa,scrollbar:#585b70
    --bind=ctrl-/:toggle-preview,ctrl-a:select-all
    --bind=ctrl-u:preview-half-page-up,ctrl-d:preview-half-page-down
    --bind='ctrl-y:execute-silent(printf %s \"\$(cat {+f})\" | pbcopy)'"

  _skip='--exclude .git --exclude node_modules --exclude Library'
  export FZF_DEFAULT_COMMAND="fd --type f --hidden $_skip"
  export FZF_CTRL_T_COMMAND=$FZF_DEFAULT_COMMAND
  export FZF_ALT_C_COMMAND="fd --type d --hidden $_skip"
  unset _skip

  export FZF_CTRL_T_OPTS="--preview='bat --color=always --style=numbers --line-range=:300 {}' --preview-window=right,55%"
  export FZF_ALT_C_OPTS="--preview='eza --tree --level=2 --icons=always --color=always {}' --preview-window=right,45%"
  export FZF_CTRL_R_OPTS="--preview='printf %s {2..} | bat --color=always -pl sh' --preview-window=down,4,wrap
    --bind='ctrl-y:execute-silent(printf %s {2..} | pbcopy)+abort'"

  source <(fzf --zsh)
fi


# ── Plugins (all from Homebrew) ───────────────────────────────────────────────
# The order matters: fzf-tab, then autosuggestions, then syntax highlighting.
_share=/opt/homebrew/share

# Tab opens a searchable list with a preview. < and > switch between groups.
if [[ -r $_share/fzf-tab/fzf-tab.zsh ]]; then
  source $_share/fzf-tab/fzf-tab.zsh
  zstyle ':fzf-tab:*' use-fzf-default-opts yes
  zstyle ':fzf-tab:*' switch-group '<' '>'
  zstyle ':fzf-tab:*' fzf-pad 4          # room for the frame
  _files=':fzf-tab:complete:(cd|eza|bat|less|nvim|code|open|mpv|yazi|y|rm|cp|mv|python3|files_here):*'
  zstyle $_files fzf-min-height 16
  zstyle $_files fzf-preview \
    'if [[ -d $realpath ]]; then eza -1 --icons=always --color=always --group-directories-first $realpath
     elif [[ -f $realpath ]]; then bat --color=always --style=plain --line-range=:200 $realpath; fi'
  unset _files
fi

# Grey text offers the rest of an old command. Right arrow, Ctrl+F or Ctrl+] takes
# it all, Option+L takes one word.
if [[ -r $_share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=80
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
  ZSH_AUTOSUGGEST_MANUAL_REBIND=1      # faster
  source $_share/zsh-autosuggestions/zsh-autosuggestions.zsh
  bindkey '^F' autosuggest-accept
  bindkey '^]' autosuggest-accept
  bindkey '^ ' autosuggest-accept
  bindkey '^[l' forward-word
fi

# Commands turn green when they exist and red when they don't.
if [[ -r $_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source $_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)
  ZSH_HIGHLIGHT_MAXLENGTH=1000
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
  ZSH_HIGHLIGHT_STYLES[command]='fg=green,bold'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=green,bold'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[function]='fg=blue'
  ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=cyan,bold'
  ZSH_HIGHLIGHT_STYLES[path]='underline'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'
  ZSH_HIGHLIGHT_STYLES[redirection]='fg=magenta'
  ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=cyan'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=#6c7086'
  # Deleting a whole folder without asking stands out before you press Enter.
  typeset -gA ZSH_HIGHLIGHT_PATTERNS=('rm -rf *' 'fg=#1e1e2e,bg=red,bold' 'rm -fr *' 'fg=#1e1e2e,bg=red,bold')
fi
unset _share


# ── Prompt ────────────────────────────────────────────────────────────────────
(( $+commands[starship] )) && source <(starship init zsh --print-full-init)

# Ghostty adds its extras (thin cursor, titles, jumping between prompts) by itself,
# but not inside tmux.
if [[ -n $TMUX && -r $GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration ]]; then
  GHOSTTY_SHELL_FEATURES=cursor,title
  source $GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration
fi


# ── Aliases ───────────────────────────────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias -- -='cd -'

if (( $+commands[eza] )); then
  alias ls='eza --group-directories-first --icons=auto'
  alias ll='eza -lh --git --group-directories-first --icons=auto'
  alias la='eza -lah --git --group-directories-first --icons=auto'
  alias lt='eza --tree --level=2 --long --icons=auto --git'
  alias lta='eza --tree --level=2 --long --icons=auto --git -a'
fi
(( $+commands[bat] )) && alias cat='bat --paging=never'

# These never ask. They print what they did.
alias mkdir='mkdir -pv'
alias cp='cp -fv'
alias mv='mv -fv'
alias rm='rm -fv'

alias n='nvim'
alias lg='lazygit'
alias t='tmux ls'
alias pip='pip3'
alias ghosttyrc='$EDITOR ~/.config/ghostty/config'
alias reload='exec zsh -l'             # start this shell again with the new settings

[[ -n $TMUX ]] && alias ssh='TERM=xterm-256color ssh'   # many servers don't know tmux


# ── Functions ─────────────────────────────────────────────────────────────────
# Make a folder and go into it.
mkcd() { command mkdir -p -- "$1" && cd -- "$1" }

# Show a folder as a tree. The first number is how deep to go (2 if you leave it out).
tre() { eza --icons=auto --tree --level="${1:-2}" "${@:2}" }

# yazi, but when you quit with q the shell moves to the folder you were in.
y() {
  local file=$(mktemp -t yazi-cwd) dir
  command yazi "$@" --cwd-file=$file
  dir=$(<$file)
  command rm -f -- $file
  [[ -n $dir && $dir != $PWD ]] && cd -- $dir
}

# tmux work layout: nvim on the left, one or two AI tools on the right, a small
# terminal below.   tdl claude   or   tdl claude opencode
tdl() {
  [[ -n $1 ]]    || { print 'Usage: tdl <ai command> [second ai command]'; return 1 }
  [[ -n $TMUX ]] || { print 'Start tmux first.'; return 1 }
  local editor=$TMUX_PANE ai ai2
  tmux rename-window -t $editor ${PWD:t}
  tmux split-window -v -l 15% -t $editor -c $PWD
  ai=$(tmux split-window -h -l 30% -t $editor -c $PWD -P -F '#{pane_id}')
  if [[ -n $2 ]]; then
    ai2=$(tmux split-window -v -t $ai -c $PWD -P -F '#{pane_id}')
    tmux send-keys -t $ai2 $2 Enter
  fi
  tmux send-keys -t $ai $1 Enter
  tmux send-keys -t $editor "$EDITOR ." Enter
  tmux select-pane -t $editor
}

# tmux square layout: nvim and lazygit on top, a terminal and opencode below.
tds() {
  [[ -n $TMUX ]] || { print 'Start tmux first.'; return 1 }
  local editor=$TMUX_PANE term git ai
  tmux rename-window -t $editor ${PWD:t}
  term=$(tmux split-window -v -l 50% -t $editor -c $PWD -P -F '#{pane_id}')
  git=$(tmux split-window -h -l 50% -t $editor -c $PWD -P -F '#{pane_id}')
  ai=$(tmux split-window -h -l 50% -t $term -c $PWD -P -F '#{pane_id}')
  tmux send-keys -t $git lazygit Enter
  tmux send-keys -t $ai opencode Enter
  tmux send-keys -t $editor "$EDITOR ." Enter
  tmux select-pane -t $editor
}

# A Mac lets you type `cd github` for a folder named GITHUB, and then shows the
# name as you typed it. Switch to the real name, because Claude and other tools
# remember a folder by its exact path.
_real_name() {
  local real=$(builtin pwd -P)
  [[ $real != $PWD && ${(L)real} == ${(L)PWD} ]] && builtin cd -q -- $real
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _real_name
_real_name


# ── Last things ───────────────────────────────────────────────────────────────
# Private or this-Mac-only settings go in ~/.zshrc.local, which is not on GitHub.
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local

# cd learns the folders you use: `cd sparkle` works from anywhere, and `cdi` shows
# a list to pick from. This has to stay the last line.
(( $+commands[zoxide] )) && source <(zoxide init zsh --cmd cd)
