#!/bin/bash
set -euo pipefail

# このスクリプトの場所から dotfiles のルートを求める(clone 先に依存しない)
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIRCONFIG="$HOME/.config"

# 既に実体のファイル/ディレクトリがある場合は .bak に退避してからリンクを張る
link() {
  local src="$1" dest="$2"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "backup: $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
  fi
  ln -sfn "$src" "$dest"
  echo "link: $dest -> $src"
}

# アプリが書き換えるファイル用。リンクせずコピーする
# 内容が違う既存のファイルは .bak に退避する
copy() {
  local src="$1" dest="$2"
  if cmp -s "$src" "$dest"; then
    echo "same: $dest"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ]; then
    echo "backup: $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
  fi
  cp "$src" "$dest"
  echo "copy: $src -> $dest"
}

mkdir -p "$DIRCONFIG"

link "$DOTFILES/.config/nvim"          "$DIRCONFIG/nvim"
link "$DOTFILES/.config/fish"          "$DIRCONFIG/fish"
link "$DOTFILES/.config/starship.toml" "$DIRCONFIG/starship.toml"
link "$DOTFILES/.config/aerospace"     "$DIRCONFIG/aerospace"
link "$DOTFILES/.config/borders"       "$DIRCONFIG/borders"
link "$DOTFILES/.config/rex"           "$DIRCONFIG/rex"
# Ghostty (macOS) は Application Support 配下の設定を読む
GHOSTTY_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
mkdir -p "$GHOSTTY_DIR"
link "$DOTFILES/.config/ghostty/config" "$GHOSTTY_DIR/config"
link "$DOTFILES/.tmux.conf"            "$HOME/.tmux.conf"
link "$DOTFILES/.Rprofile"             "$HOME/.Rprofile"
link "$DOTFILES/changelog.config.js"   "$HOME/changelog.config.js"

# Claude Code は /model などで settings.json を書き換えるのでコピーにする
copy "$DOTFILES/.claude/settings.json" "$HOME/.claude/settings.json"

echo '---SymLink Done.---'
