# Rules for AI tools in this repo

Personal Mac setup. The README says what each folder is and where its files go.

## How it works

- **Mac only.** The Linux setup was removed on purpose. Don't add it back.
- **The live files are real files in their normal places** (`~/.zshrc`,
  `~/.config/...`). No symlinks, no install script, no hidden dotfiles folder, no
  sync tool. The owner asked for exactly this.
- **This repo lives only on GitHub.** To change something: edit the live file, try
  it, then copy it into a temporary clone, commit, push, and remove the clone.
- **The repo is public.** Before every push, look through the diff for passwords,
  keys, private paths and names. Private settings go in `~/.zshrc.local`.
- Write comments and documents in short, plain English.

## Check before you push

```sh
for f in zsh/.z*; do zsh -n $f; done
ghostty +validate-config --config-file=ghostty/config
tmux -L check -f tmux/tmux.conf new -d \; kill-server       # its own server
STARSHIP_CONFIG=starship/starship.toml starship prompt
mpv --config-dir=$PWD/mpv --vo=null --ao=null --frames=1 --keep-open=no av://lavfi:testsrc
~/.local/share/nvim/mason/bin/stylua --check nvim             # then start nvim, :checkhealth
```

- Never stop the running tmux server or Ghostty: the owner's work is in them. Try
  tmux changes on a server of your own (`tmux -L name`).
- `~/.zshenv` is read by every shell, also by yours. Replace it in one step (write
  a new file, then `mv` it over the old one).
- Ghostty allows no comment behind a value. It has to be on its own line.

## Made this way on purpose

- One theme everywhere: Catppuccin Mocha.
- **zsh**: AI tools get a plain shell without prompts, pagers or colours. The part
  at the top of `.zshenv` and `.zshrc` finds out who is asking. `rm`, `cp` and `mv`
  never ask.
- **Closing never asks**, in Ghostty and in tmux, also when a program is still
  running. The owner wants as few interruptions as possible: add no questions.
  In tmux, prefix u brings back what was closed last.
- **tmux**: only Option+arrows and Option+Esc work without the prefix. Other such
  keys were removed because they get in the way of programs. Claude is not started
  again after a restart.
  The tabs are slanted, teal, one row high and show the folder. The owner chose
  this from five looks; longer names took too much space. The session name on the
  left always stays, also with one session. The computer name is not needed.
  Messages are teal text on the right, so that they never cover the tabs. Tabs
  can't be dragged with the mouse: a careless click would move them.
- **nvim**: saving never formats a file, and nothing moves on the screen. No
  Markdown style warnings. clangd is Apple's and jdtls is from Homebrew, because
  Mason's jdtls download does not work.
- **mpv**: a video plays with its own sound, even if a sound file with a similar
  name lies next to it. The window has no title bar.
