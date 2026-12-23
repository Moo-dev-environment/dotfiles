# dotfiles

My Mac setup: terminal, shell, prompt, windows, editor and video player.
Everything uses the same colours, [Catppuccin Mocha](https://catppuccin.com).

| Folder | What it is | Where the files go |
|---|---|---|
| `ghostty` | The terminal app | `~/.config/ghostty/config` |
| `zsh` | The shell, where commands are typed | `~/.zshenv`, `~/.zprofile`, `~/.zshrc` |
| `starship` | The prompt: folder and git state | `~/.config/starship.toml` |
| `tmux` | Windows and splits that keep running | `~/.config/tmux/tmux.conf` |
| `nvim` | The editor ([LazyVim](https://www.lazyvim.org)) | `~/.config/nvim/` |
| `mpv` | The video player | `~/.config/mpv/` |

The files on the Mac are normal files, not links to this repo. This repo is the
safe copy on GitHub. Every file explains itself in its comments.

## Set up a new Mac

You need [Homebrew](https://brew.sh). Step 2 replaces the files you already have.

```sh
# 1. The programs
brew install --cask ghostty font-caskaydia-mono-nerd-font
brew install bat eza fd fzf fzf-tab git-delta imagemagick jdtls lazygit mpv neovim node \
  ripgrep starship tmux yazi zoxide zsh-autosuggestions zsh-completions zsh-syntax-highlighting

# 2. The files
git clone https://github.com/Moo-dev-environment/dotfiles.git /tmp/dotfiles && cd /tmp/dotfiles
mkdir -p ~/.config/{ghostty,tmux,mpv,nvim}
cp zsh/.z* ~/
cp ghostty/config ~/.config/ghostty/
cp starship/starship.toml ~/.config/
cp tmux/tmux.conf ~/.config/tmux/
cp mpv/*.conf ~/.config/mpv/
cp -R nvim/ ~/.config/nvim/

# 3. The helper that brings tmux windows back after a restart
git clone https://github.com/tmux-plugins/tmux-resurrect ~/.config/tmux/plugins/tmux-resurrect
```

4. Start `nvim` once and wait a minute: it downloads its plugins by itself. When you
   open your first file, it gets the helpers for the languages.
5. System Settings > Keyboard > Keyboard Shortcuts > Input Sources: turn both off.
   Otherwise the Mac keeps Ctrl+Space for itself, and tmux needs it.
6. Press Option+\` once. The Mac asks if Ghostty may listen for this key.

## Save a change

Change the file on the Mac and try it. Then copy it into this repo, for example:

```sh
git clone https://github.com/Moo-dev-environment/dotfiles.git /tmp/dotfiles && cd /tmp/dotfiles
cp ~/.config/tmux/tmux.conf tmux/
git commit -am "tmux: what changed" && git push
```

This repo is public. Passwords, keys and private things go in `~/.zshrc.local`,
which is never copied here.

## Keys

### Ghostty (the terminal)

| Keys | What they do |
|---|---|
| Option+\` | A terminal drops down from the top, in any app. In Ghostty also Cmd+Ctrl+Space |
| Cmd+Z | Brings back a tab or split you just closed, still running |
| Cmd+D, Cmd+Shift+D | Split to the right, split below |
| Cmd+Shift+H J K L | Go to the split on the left, below, above, right |
| Cmd+Shift+Z | Make one split big, and small again |
| Cmd+Shift+R | Load the settings again |

### zsh (the shell)

| Keys | What they do |
|---|---|
| → or Ctrl+F | Take the grey suggestion. Option+L takes one word of it |
| ↑ | Older commands that start with what you typed |
| Tab | A list to pick from. On an empty line: the files here |
| Ctrl+R, Ctrl+T, Option+C | Search old commands, files, folders |
| Option+←, Option+→ | Jump by word (in tmux: Ctrl+←, Ctrl+→) |
| Shift+Enter | New line without running the command |
| Ctrl+Z | Pause a program, and again to go back to it |

| Command | What it does |
|---|---|
| `cd name` | Goes to a folder you used before, from anywhere. `cdi` shows a list |
| `y` | File manager. The shell follows you to the folder you end in |
| `ll`, `la`, `lt` | Lists of files: normal, with hidden ones, as a tree |
| `n`, `lg` | nvim, lazygit |
| `mkcd name` | Makes a folder and goes into it |
| `tdl claude` | In tmux: nvim, Claude and a terminal side by side |
| `reload` | Starts the shell again with new settings |

### tmux (windows that keep running)

Press Ctrl+Space, let go, then the key. **Ctrl+Space ? shows all keys.**

| Keys | What they do |
|---|---|
| Ctrl+Space c | New window |
| Ctrl+Space a | New window with Claude, in the same folder |
| Ctrl+Space y | New window with the file manager, in the same folder |
| Option+←, Option+→ | Go to the window on the left or right |
| Ctrl+Space \\ and - | Split to the right, split below |
| Ctrl+Space f | Pick a folder and open it in a new window |
| Ctrl+Space g | Git (lazygit) on top of everything |
| Ctrl+Space Enter | A small terminal that floats |
| Ctrl+Space x, or Option+Esc | Close this split at once. It never asks |
| Ctrl+Space u | Bring back what you closed last: the folder and its Claude chat |
| Ctrl+Space d | Leave tmux. Everything keeps running: `tmux attach` |

The teal tab is the open window. A green ● means that Claude is working there, a
grey ○ that it waits for you. A yellow tab rang the bell. The name is the folder;
what the chat is about is in the Ghostty title and in the window list
(Ctrl+Space w). All windows are saved every 10 minutes and come back after a
restart.

### nvim (the editor)

Press Space and wait: a menu shows all keys. Space s k searches them.

| Keys | What they do |
|---|---|
| Space Space, Space / | Find a file, find text in all files |
| Space e | The list of files on the left |
| Space r r | Run this file: C, C++, Go, Java, JavaScript, Lua, Python, shell, TypeScript |
| Space c f | Clean up the formatting |
| Space c a, Space c r | Fix this problem, rename this everywhere |
| gd, K | Go to where it is made, explain it |
| Space d b, Space d c | Stop at this line, start the debugger |
| Space t t | Run the tests in this file |
| Space g v, Space g g | See all changes side by side, lazygit |
| Space a c | Claude beside your file |

The C++ debugger needs your Mac password the first time. To allow it for good:
`sudo DevToolsSecurity -enable`.

### mpv (the video player)

| Keys | What they do |
|---|---|
| \[ and \], delete | Slower, faster, normal speed |
| ↑ ↓, ← → | Volume, 5 seconds back or forward |
| , and . | One picture back or forward |
| s | Save a picture in `~/Pictures/mpv` |
| ? | All keys |
