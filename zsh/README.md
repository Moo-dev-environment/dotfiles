# zsh config

Small, fast, **agents-first**. The shell is mostly driven by AI agents (Claude
Code, Codex, ...) and only occasionally typed in, so the config has two halves:

- **Agent shells** get a minimal, stock zsh that never waits for a human.
- **Your terminal** (Ghostty) gets the comfortable interactive setup.

See [REFERENCE.md](REFERENCE.md) for the short cheatsheet.

## Layout

```
zsh/
  .zshenv             # every zsh: when an agent is detected, load agent-env.zsh
  agent-env.zsh       # env agents need: pagers/editors off, no prompts, PATH, UTF-8
  agent.zsh           # the whole agent-mode shell setup (replaces conf.d/ for agents)
  .zshrc              # loader: agent -> agent.zsh and stop; human -> conf.d/*
  .zprofile           # login-shell hook
  conf.d/             # HUMAN terminal only (never loaded for agents)
    00-os.zsh         # _os detection
    10-env.zsh        # locale, EDITOR, XDG, pager/bat, LS_COLORS, PATH
    20-options.zsh    # setopt, history, WORDCHARS
    30-completion.zsh # fpath, compinit (24h cache + zcompile), zstyles
    40-keybindings.zsh# emacs mode, smart Tab, word nav, quoting widgets
    50-fzf.zsh        # fzf env + key bindings (Ctrl-T / Ctrl-R / Alt-C / **<Tab>)
    55-plugins.zsh    # autosuggestions, syntax-highlighting, prefix history search
    60-prompt.zsh     # starship
    65-aliases.zsh    # the aliases actually used (nav, ls/cat, cp/mv/rm, pip)
    74-tmux.zsh       # t, tdl, tds
    76-functions.zsh  # dotlinks, mkcd, tre
    82-macos.zsh      # APFS case-fix hook
    90-tools.zsh      # zoxide (must be last)
```

## How agent shells stay unblocked

Claude Code runs each command in a fresh non-interactive `zsh -c`, after replaying
a **snapshot** of whatever aliases, functions and options `.zshrc` left defined.
Exports are **not** in the snapshot. That drives the design:

| Piece | Runs for | Does |
|---|---|---|
| `~/.zshenv` -> `.zshenv` | every zsh, when `CLAUDECODE` / `AI_AGENT` is set | loads `agent-env.zsh`: pagers `cat`, editors `true`, no git/npm/pip prompts, Homebrew + `~/.local/bin` on `PATH`, UTF-8 locale |
| `agent.zsh` (via `.zshrc`) | interactive shells when `CLAUDECODE` / `AI_AGENT` is set or stdin/stdout isn't a tty | stock options (`null_glob`, `glob_dots`, `correct` off), **no aliases** except `cp`/`mv`/`rm` = `-f`, and **none of `conf.d/`** |

Skipping `conf.d/` is the big win: the snapshot an agent replays before every
command drops from ~143 KB of functions (completion, plugins, fzf, prompt) to 0,
and shell startup from ~90 ms to ~10 ms. A tool on a real pty that isn't
auto-detected can opt in with `export AI_AGENT=1`.

Your own terminal never matches the agent test, so it loads everything.

## Install (macOS)

```sh
DOT=~/GITHUB/Moo-dev-environment/dotfiles
for f in .zshrc .zprofile .zshenv; do
  [ -e ~/$f ] && [ ! -L ~/$f ] && mv ~/$f ~/$f.backup-$(date -u +%Y%m%dT%H%M%SZ)
  ln -sfn "$DOT/zsh/$f" ~/$f
done
exec zsh
dotlinks            # verify every config link
```

Moved the clone? Every symlink breaks at once. Re-point with
`zsh -f -c 'ln -sfn <new>/zsh/.zshrc ~/.zshrc'`, open a new shell, then `dotlinks --fix`.

Tools:

```sh
brew install zsh-autosuggestions zsh-syntax-highlighting starship fzf fd bat eza ripgrep zoxide jq gh
```

## Ordering invariants (human modules)

| Constraint | Where | Why |
|---|---|---|
| `_os` set first | `00` | other modules branch on it |
| `XDG_CACHE_HOME` before compinit | `10` -> `30` | compinit writes its dump there |
| `fpath` before `compinit` | `30` | completions are scanned at compinit time |
| `bindkey '^I'` before fzf | `40` -> `50` | fzf saves the previous Tab binding as `fzf_default_completion` |
| zoxide last | `90` | it overrides `cd`; its doctor warns if a hook registers after it |

## Design notes

- **Never name a local `path`**: zsh ties `path` to `PATH`; `local path=...` breaks command lookup.
- **`BAT_THEME`** is `tokyonight_night` only when the theme exists *and* `bat cache --build` has run; else `ansi`.
- **History**: `share_history` on, `inc_append_history` off (both would duplicate). A leading space keeps a command out of history.
- **APFS case-fix** (`82`): macOS is case-preserving, so `cd github` keeps `$PWD` as typed; the hook rewrites it to the on-disk casing.
- **`tds`** runs `hunk diff --watch`; `hunk` isn't installed, so that pane errors.
- **`~/.zshrc.local`** (untracked) holds machine-local bits such as the `codex1`/`codex2` launchers.

## Pruned 2026-12-17

Removed because shell history (15 days) and installed tools showed they were
never used: git aliases and worktree helpers, docker/npm/python/rails aliases,
ffmpeg/imagemagick helpers, the Linux module, macOS helper aliases, the fzf picker
functions, extra tmux aliases/layouts, utility functions (`extract`, `serve`,
`json`, ...), `direnv`/`mise`/`thefuck`/`atuin`/`try` hooks, the terminal-title hook
(Ghostty does it), the `vcs_info` prompt fallback, and the
history-substring-search plugin (zsh's built-in prefix search replaces it).
Restore from git history (`c8522eb`) or the local, git-ignored
`dotfiles/zsh.backup-20261217T051019Z/`.

## Validate after editing

```sh
for f in .zshrc .zshenv agent.zsh agent-env.zsh conf.d/*.zsh; do zsh -n "$f" || echo "FAIL $f"; done
zsh -ic 'typeset -f | wc -c'   # agent shell: should print 0
time zsh -ic exit              # agent shell: ~10 ms
dotlinks                       # all live symlinks point into the repo
```

Reload your terminal with `reload` or `exec zsh`.

## Troubleshooting

- **Slow terminal startup?** `zsh -ixc : 2>&1 | tail -50`. Usual cause: compinit
  rebuild (delete `~/.cache/zsh/zcompdump*`).
- **`compinit: insecure directories`?** `compaudit | xargs chmod g-w,o-w`.
- **fzf `**` trigger dead?** `bindkey '^I'` must show `fzf-completion`.
- **Agent seems to get your aliases?** It's running an old snapshot; start a new session.
