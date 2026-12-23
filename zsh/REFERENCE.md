# zsh cheatsheet

What is left after the 2026-12-17 prune. Everything here is for **your terminal**;
agent shells get a stock shell (see README, "How agent shells stay unblocked").

## Aliases

| Alias | Expands to |
|---|---|
| `..` `...` `-` | `cd ..`, `cd ../..`, `cd -` |
| `ls` | `eza --group-directories-first --icons=auto` |
| `la` | `eza -lah --git ...` (long + all + git status) |
| `lt` / `lta` | `eza --tree --level=2 --long --git` (`lta` adds hidden) |
| `cat` | `bat --paging=never` |
| `mkdir` | `mkdir -pv` |
| `cp` `mv` `rm` | `-fv`: force + verbose, **never prompt** |
| `pip` | `pip3` |
| `reload` | `source ~/.zshrc` |
| `dot` | `cd` to the dotfiles repo |
| `ghosttyrc` | open the Ghostty config in `$EDITOR` |
| `t` | `tmux ls` |

## Functions

| Function | Does |
|---|---|
| `mkcd <dir>` | `mkdir -p` and `cd` into it |
| `tre [depth] [args]` | `eza --tree` (default depth 2) |
| `dotlinks [--fix]` | check that live config symlinks point into this repo |
| `tdl <ai> [<ai2>]` | tmux dev layout: editor + terminal strip + 1-2 AI panes |
| `tds` | tmux "dev square" (editor / diff / terminal / opencode; needs `hunk`) |

`cd` is zoxide's (`cd <partial>` jumps by frecency; `cdi` is the fzf picker).

## Keybindings

| Keys | Action |
|---|---|
| `Tab` | smart complete (fzf for `**<Tab>`) |
| `Ctrl-T` / `Ctrl-R` / `Alt-C` | fzf: files / history / cd |
| `Up` `Down` `Ctrl-P` `Ctrl-N` | history search by typed prefix |
| `Ctrl-F` `Ctrl-]` `Ctrl-Space` | accept autosuggestion (`Alt-L` = one word) |
| `Ctrl-Left/Right` `Alt-B/F` | word jump |
| `Ctrl-A` `Ctrl-E` `Ctrl-K` `Ctrl-W` `Alt-D` `Ctrl-Y` | line edit |
| `Ctrl-_` / `Ctrl-Alt-_` | undo / redo |
| `Ctrl-X Ctrl-E` | edit the command in `$EDITOR` |
| `Ctrl-Q` | stash the line, run something else first |
| `Alt-'` / `Alt-"` | single / double quote the current word |
| in fzf: `Ctrl-Y` | copy selection to the clipboard |
| in fzf: `?` or `Ctrl-/` | toggle preview |

## Options worth knowing (`conf.d/20-options.zsh`)

`auto_cd`, `glob_dots` and `null_glob` are on here (convenient interactively);
**agent shells turn them off**. `correct` is off everywhere. `rm_star_silent`:
`rm *` never asks. History is shared across shells and ignores duplicates and
space-prefixed commands.

## Agent shells

Detected when `CLAUDECODE` or `AI_AGENT` is set, or stdin/stdout isn't a terminal.

| Area | In an agent shell |
|---|---|
| Modules | none of `conf.d/` is loaded (snapshot ~0 bytes, ~10 ms startup) |
| Pagers | `PAGER`/`GIT_PAGER`/`GH_PAGER`/`SYSTEMD_PAGER` = `cat`, `AWS_PAGER` empty, `MANPAGER='col -bx'` |
| Editors | `GIT_EDITOR`/`GIT_SEQUENCE_EDITOR` = `true` |
| Prompts | `GIT_TERMINAL_PROMPT=0`, `npm_config_yes`, `PIP_NO_INPUT`, `NONINTERACTIVE`, `DEBIAN_FRONTEND` |
| Toolchain | Homebrew and `~/.local/bin` prepended to `PATH` if missing; `LANG` defaults to `en_US.UTF-8` |
| Globbing | `null_glob` / `glob_dots` off, `nomatch` on |
| Aliases | none, except `cp`/`mv`/`rm` = `-f` (no `-v`) |
| `cd` | the builtin |

Revert: delete `~/.zshenv` and `agent.zsh` (and the agent branch in `.zshrc`).
