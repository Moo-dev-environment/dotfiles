# Agent / non-interactive sessions: a minimal, stock shell that never waits for a human.
#
# ~/.zshrc sources THIS INSTEAD OF conf.d/ when CLAUDECODE or AI_AGENT is set,
# or stdin/stdout is not a tty (covers every tool driving the shell over pipes).
# A tool on a real pty can opt in with:  export AI_AGENT=1
#
# Why the interactive modules are skipped: Claude snapshots every alias,
# function and option left defined after .zshrc and replays them before EVERY
# command. Completion + plugins + fzf + prompt are ~140 KB of functions an
# agent never uses, so skipping them makes each command faster and leaves no
# widget, prompt or pager that could wait for input. Your own terminal still
# loads everything (pagers, eza, bat, zoxide, plugins, aliases).
#
# Exports are NOT snapshotted, so the env agents need (pagers, editors, prompts,
# PATH, locale) lives in agent-env.zsh, which ~/.zshenv loads for every zsh an
# agent spawns.

[[ -r $ZSH_CONFIG_DIR/agent-env.zsh ]] && source "$ZSH_CONFIG_DIR/agent-env.zsh"

# Stock zsh semantics.
#   null_glob:  `cat nonexistent*` -> bare `cat` -> blocks reading stdin.
#   glob_dots:  `rm -rf ./*` also deletes .git and every other dotfile.
#   correct:    "correct 'x' to 'y'? [nyae]" prompt.
unsetopt null_glob glob_dots correct correct_all auto_cd cdable_vars auto_pushd
setopt nomatch rm_star_silent          # unmatched glob = error; `rm *` never asks

# No look-alike aliases (eza/bat/btop/duf/du -sh/...): agents get the real tools.
unalias -m '*' 2>/dev/null
# ...except cp/mv/rm: never prompt (-f). No -v: `rm -r` would print every file.
alias cp='cp -f' mv='mv -f' rm='rm -f'
