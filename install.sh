#!/bin/sh
# dotfiles/install.sh — symlink all configs into $HOME
# Usage: cd ~/dotfiles && ./install.sh
set -eu

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

say() { printf "  %s %s\n" "$1" "$2"; }
ok()  { say "✓" "$1"; }

dot() {
    # dot src_rel dest_home  — symlink $DOTFILES/src_rel → $HOME/dest_home
    src="$DOTFILES/$1"
    dst="$HOME/$2"
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        if [ "$(readlink -f "$dst")" = "$src" ]; then
            ok "$2"
            return
        fi
        mv "$dst" "${dst}.bak"
        say "↻" "$2 → $2.bak"
    fi
    ln -sf "$src" "$dst"
    ok "$2"
}

echo "dotfiles → $HOME"
echo ""

dot "zsh/.zshrc.local"  ".zshrc.local"
dot "vim/.vimrc"        ".vimrc"
dot "vim/colors"        ".vim/colors"
dot "tmux/.tmux.conf"   ".tmux.conf"

# git config uses an include (not a symlink) so machine-specific
# identity and credentials don't leak into the public repo
if [ ! -f "$HOME/.gitconfig" ]; then
    printf '[user]\n\tname = \n\temail = \n[include]\n\tpath = %s/git/config\n' "$DOTFILES" > "$HOME/.gitconfig"
    say "✎" ".gitconfig (created — fill in your name + email)"
elif ! grep -q "path = .*/git/config" "$HOME/.gitconfig" 2>/dev/null; then
    printf '\n[include]\n\tpath = %s/git/config\n' "$DOTFILES" >> "$HOME/.gitconfig"
    ok ".gitconfig (include added)"
else
    ok ".gitconfig (include present)"
fi

echo ""
echo "Done. Open a new shell or: source ~/.zshrc.local"