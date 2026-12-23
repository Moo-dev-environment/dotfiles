# ~/.zshenv
# Every zsh reads this file, even the hidden ones that scripts and AI agents
# start. Keep it short and fast: a mistake here breaks every shell at once.
#
# It only acts for AI agents. An agent can't scroll a pager or answer a
# question, so programs have to print plainly and never wait. Your own terminal
# skips the whole block.

if [[ -n ${CLAUDECODE-}${AI_AGENT-}${CODEX_CI-}${CODEX_SANDBOX-}${GEMINI_CLI-}${CURSOR_AGENT-} ||
      ( -n ${OPENCODE-} && -z ${OPENCODE_TERMINAL-} ) ]]; then
  _agent_shell=1                       # ~/.zshrc checks this

  # Add the usual folders to PATH only if they are missing. Never reorder what is
  # there: the agent may be working inside a Python environment.
  for _d in /opt/homebrew/sbin /opt/homebrew/bin ~/bin ~/.local/bin; do
    [[ -d $_d && ":$PATH:" != *":$_d:"* ]] && PATH="$_d:$PATH"
  done
  unset _d
  export PATH LANG="${LANG:-en_US.UTF-8}"

  # Print, don't page. Never open an editor.
  export PAGER=cat GIT_PAGER=cat GH_PAGER=cat AWS_PAGER=
  export MANPAGER='col -bx'
  export GIT_EDITOR=true GIT_SEQUENCE_EDITOR=true GIT_MERGE_AUTOEDIT=no

  # Don't ask. Say yes, or fail straight away.
  export GIT_TERMINAL_PROMPT=0 PIP_NO_INPUT=1 npm_config_yes=true
  export NONINTERACTIVE=1
fi
