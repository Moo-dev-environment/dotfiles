# ~/.zshenv — read by EVERY zsh, including the non-interactive `zsh -c` shells
# Claude Code and other agents run each command in (they never read .zshrc;
# they only replay aliases/functions/options from a snapshot, NOT exports).
# So the env that keeps agents from blocking must be set here.
#
# Only acts when an agent says so (Claude Code sets CLAUDECODE and AI_AGENT).
# Keep this tiny: it runs for every zsh, and an error here hits all of them.

if [[ -n ${CLAUDECODE-}${AI_AGENT-} ]]; then
  _agent_env="${${(%):-%N}:A:h}/agent-env.zsh"
  [[ -r $_agent_env ]] || _agent_env="$HOME/GITHUB/Moo-dev-environment/dotfiles/zsh/agent-env.zsh"
  [[ -r $_agent_env ]] && source "$_agent_env"
  unset _agent_env
fi
