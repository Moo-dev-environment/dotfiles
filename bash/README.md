# Bash

**Bash** is the default login shell on Omarchy/Arch. These are the small
startup files that bash reads when a shell starts. They're intentionally thin —
almost all the real shell behaviour (aliases, functions, prompt, completions)
comes from **Omarchy's defaults**, which these files `source` rather than
duplicate.

> **Note — these files are COPIES, not symlinks.** Unlike the other tools in this
> repo, `~/.bashrc` etc. are *not* symlinked to this directory. The files here are
> a snapshot for reference/backup. Editing a file here does **not** change your
> live shell — edit `~/.bashrc` directly for that, then re-copy here if you want
> the repo to stay current. (Deliberate: Omarchy owns the substance of these
> files, so there's little personal config to version.)
>
> **Which shell where:** on the **Omarchy box** bash is the login shell (this
> dir); on the **Mac** the shell is zsh (`../zsh/`, live-symlinked there). zsh
> is dormant on the Omarchy box.

## Which file runs when?

Bash has a slightly confusing startup model. The short version:

| File | Read when |
|---|---|
| `.bash_profile` | a **login** shell starts (TTY login, SSH). Terminal windows inside Hyprland are *not* login shells, so on the desktop this rarely runs |
| `.profile` | login shells of `sh`-compatible shells; bash uses it only if `.bash_profile` is absent (kept here for portability) |
| `.bashrc` | every **interactive non-login** shell (each new terminal window / tmux pane), plus login shells via `.bash_profile` |
| `.bash_logout` | a login shell **exits** |

The standard idiom (used here) is for `.bash_profile` to source `.bashrc`, so a
login shell gets the interactive setup too — meaning in practice `.bashrc` is
where everything lives.

---

## `.bashrc`

```bash
# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return
```

`$-` is the set of current shell flags; it contains `i` only for **interactive**
shells. So this line says: if this shell isn't interactive (e.g. it's running a
script), do nothing further and return immediately. This guard must stay at the
top — sourcing interactive-only setup in a script context can break things or
slow them down.

```bash
# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc
```

Pulls in **Omarchy's** entire default bash setup — its aliases, helper functions,
prompt, completion wiring, etc. This is why your bash feels configured even
though these files are nearly empty: the substance lives in Omarchy's managed
file, which gets updated when Omarchy updates. The comment is the key guidance:
**don't edit Omarchy's file; override below it.** Anything you define *after* this
line wins over the defaults.

```bash
. "$HOME/.local/share/../bin/env"
```

Sources an `env` script (the odd `.local/share/../bin` path normalises to
`~/.local/bin/env`) that puts `~/.local/bin` on `$PATH`. It was added by a
standalone installer you ran, most likely **uv's** (`astral.sh/uv/install.sh`).
Omarchy itself doesn't add it. Installers of that kind append the same line to
`.bashrc`, `.bash_profile` **and** `.profile`, which is why all three files
have it. (Not rustup: its script lives at `~/.cargo/env`.) `.` is the POSIX
synonym for `source`.

> Your personal aliases/exports/functions go **after** the Omarchy `source`
> line (the "Add your own … here" spot in the live file), so they override
> Omarchy's defaults. Leaving the `env` line last is fine.

---

## `.bash_profile`

```bash
[[ -f ~/.bashrc ]] && . ~/.bashrc
. "$HOME/.local/share/../bin/env"
```

For login shells: if `.bashrc` exists, source it (so login shells get the full
interactive config), then ensure the `env` PATH additions are present. Without
the first line, a login shell — like an SSH session — would skip `.bashrc`
entirely and you'd lose all your aliases. The second line matters for
non-interactive login shells (see *Best practices*).

---

## `.profile`

```bash
. "$HOME/.local/share/../bin/env"
```

A minimal POSIX-shell profile that just loads the `env` PATH script (the same
installer added it). It's read by login shells of *other* POSIX shells
(`sh -l`, `dash -l`) and by some display managers' session scripts. **Bash
ignores it** while `.bash_profile` exists. (Cron reads none of these files;
cron jobs need explicit paths.)

---

## `.bash_logout`

```bash
#
# ~/.bash_logout
#
```

Runs when a login shell exits. Currently just the stock header comment — a place
to put cleanup (e.g. `clear` to wipe the screen on logout) if you ever want it.

---

## Best practices

- **Add personal config to `~/.bashrc`** (the live file), after the Omarchy
  `source` line. Keep it idempotent and fast — it runs for every new shell.
- **Don't edit Omarchy's `default/bash/rc`** — it's overwritten on update.
  Override instead.
- After editing the live `~/.bashrc`, apply it with `source ~/.bashrc` (or just
  open a new terminal), then sync the copies (below).
- **Keep the second `env` line in `.bash_profile`.** It looks redundant
  (`.bashrc` already sources `env`), but in a *non-interactive* login shell
  (`bash -lc …`) `.bashrc` returns at its interactive guard before reaching
  its own `env` line. So `.bash_profile`'s copy is the only thing putting
  `~/.local/bin` on `PATH` there. Installer `env` scripts like uv's guard
  with a `case ":$PATH:"` check, so running it twice in an interactive login
  shell is harmless (confirm with `cat ~/.local/bin/env`).
- The `env` lines are **unguarded**: on a machine without `~/.local/bin/env`,
  every shell prints `No such file or directory`. If you ever see that, change
  each one to `[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"`, as
  the zsh config does.

## Keep the copies in sync (Omarchy box)

Because these are copies, they drift silently. From the repo root:

```bash
# Show drift (no output = in sync):
for f in .bashrc .bash_profile .profile .bash_logout; do diff -u "bash/$f" "$HOME/$f"; done

# Live wins — copy live → repo:
for f in .bashrc .bash_profile .profile .bash_logout; do cp "$HOME/$f" "bash/$f"; done
```

## Validate after editing

```bash
# Repo copies (works on any machine, including the Mac):
for f in bash/.bashrc bash/.bash_profile bash/.profile bash/.bash_logout; do bash -n "$f" && echo "ok $f"; done

# Syntax-check without running it:
bash -n ~/.bashrc && echo "syntax OK"

# Full interactive load test (should return cleanly):
bash -ic ':' && echo "loads OK"
```
