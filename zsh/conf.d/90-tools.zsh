# Tool integrations (eval hooks). Deliberately the LAST module: zoxide replaces
# `cd`, and its doctor warns if any hook registers after it.
# (direnv / mise / thefuck / atuin / try removed: not installed or never used.)

command -v zoxide &>/dev/null && eval "$(zoxide init zsh --cmd cd)"
