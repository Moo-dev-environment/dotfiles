# Environment that makes tools print plainly or fail fast instead of waiting
# for a human. Shared by:
#   - ~/.zshenv            (every zsh an agent spawns, incl. non-interactive `zsh -c`)
#   - agent.zsh            (agent/non-tty interactive shells, sourced by ~/.zshrc)
# Keep this file tiny, fast and free of side effects other than `export`.

# Toolchain: agents must find Homebrew and user bins (rg, fd, jq, gh, ...) even when
# launched from the Dock/an IDE with a bare PATH. Prepend only what's missing, in the
# same precedence as 10-env.zsh, and never reorder what's already there.
for _d in "$HOME/.local/bin" "$HOME/bin" /opt/homebrew/sbin /opt/homebrew/bin; do
  [[ -d $_d && ":$PATH:" != *":$_d:"* ]] && PATH="$_d:$PATH"
done
unset _d
export PATH
export LANG="${LANG:-en_US.UTF-8}"   # UTF-8 for python/git/less output

# Pagers / editors: never open one.
export PAGER=cat GIT_PAGER=cat GH_PAGER=cat SYSTEMD_PAGER=cat AWS_PAGER=
export MANPAGER='col -bx'            # readable man output, no pager
unset MANROFFOPT                     # (-c overstrike only makes sense with bat)
export GIT_EDITOR=true GIT_SEQUENCE_EDITOR=true GIT_MERGE_AUTOEDIT=no

# Prompts: fail fast / assume yes instead of asking.
export GIT_TERMINAL_PROMPT=0         # no username/password prompt
export npm_config_yes=true           # npx: "Ok to proceed? (y)"
export PIP_NO_INPUT=1
export NONINTERACTIVE=1              # Homebrew installer
export DEBIAN_FRONTEND=noninteractive
