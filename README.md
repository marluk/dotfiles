# dotfiles

marluk's configs — zsh, vim, git, tmux, terminal colors. Managed as a git
repo with symlinks so changes sync across machines.

## Quick start (new machine)

```sh
git clone https://github.com/marluk/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

`install.sh` is safe to re-run — it backs up existing files to `.bak` before
symlinking.

## What's in here

| Directory  | Files                     | What it does |
|------------|---------------------------|--------------|
| `zsh/`     | `.zshrc.local`            | History dedup, multi-line fix (sourced by grml zshrc) |
| `vim/`     | `.vimrc`, `colors/`       | Vim config + Monokai colorscheme |
| `git/`     | `.gitconfig`              | Global git aliases and settings |
| `tmux/`    | `.tmux.conf`              | Tmux keybinds and styling |
| `terminal/`| color schemes             | Terminal emulator themes |

## Adding a new config

1. Put the file in the right subdirectory (e.g. `git/.gitconfig`)
2. `./install.sh` again to pick up the new symlink
3. Commit and push

## zsh history behavior

- Only the **latest** copy of each command is kept — duplicates from earlier
  in history are removed automatically
- Multi-line backslash continuations (`echo hello \` + Enter + `world`) are
  collapsed to a single line so Ctrl-R history search works cleanly
- Pasted multi-line blocks get `; ` separators