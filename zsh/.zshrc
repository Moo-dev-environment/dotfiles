# ~/.zshrc — thin loader; the real config lives in conf.d/*.zsh modules.
# See README.md for layout/ordering invariants, REFERENCE.md for the cheatsheet.

# Resolve this file's real directory (through symlinks) so ~/.zshrc can be a
# symlink into the dotfiles repo and the modules still resolve.
ZSH_CONFIG_DIR="${${(%):-%N}:A:h}"
[[ -d "$ZSH_CONFIG_DIR/conf.d" ]] || ZSH_CONFIG_DIR="$HOME/GITHUB/Moo-dev-environment/dotfiles/zsh"
# Repo root, derived — never hardcode the clone path (aliases use $DOTFILES).
export ZSH_CONFIG_DIR DOTFILES="${ZSH_CONFIG_DIR:h}"

# Agents (Claude Code, Codex, ...) and anything without a terminal get a minimal,
# stock shell instead of the interactive modules below. See agent.zsh.
if [[ -n ${CLAUDECODE-}${AI_AGENT-} || ! -t 0 || ! -t 1 ]] && [[ -r $ZSH_CONFIG_DIR/agent.zsh ]]; then
  source "$ZSH_CONFIG_DIR/agent.zsh"
  return 0
fi

for _mod in "$ZSH_CONFIG_DIR"/conf.d/[0-9]*.zsh(N); do
  source "$_mod"
done
unset _mod

# Machine-local overrides — not tracked in the repo.
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
