dotfiles
========

My dotfiles for macOS.

| Role | Tool |
| --- | --- |
| Shell | zsh + [Starship](https://starship.rs/) |
| Editor | Neovim ([LazyVim](https://www.lazyvim.org/)) |
| Terminal | Ghostty |
| Terminal multiplexer | Rex |
| Window manager | AeroSpace |

Neovim, Ghostty and Rex use the TokyoNight theme. The Starship prompt uses matching colors.

Setup
-------------
```bash
git clone https://github.com/tayatoshi/dotfiles.git
cd dotfiles
brew bundle --file=brew/Brewfile
./shellscript/install_dotfiles.sh
```

`install_dotfiles.sh` only creates symlinks, and works from wherever the repository is cloned.
If a real file or directory already exists at a target path, it is moved to `<path>.bak` before the link is created.

`.zshrc`, `.latexmkrc` and `vscode/settings.json` are not linked by the script. To link `.zshrc`, run this from the repository root:
```bash
ln -s "$PWD/.zshrc" ~/.zshrc
```

These are not in the Brewfile and need to be installed separately: Starship (required by `.zshrc`), fzf (used by `fd` and `fdr`), Ghostty and Rex.

Tools
-------------
### zsh
- Aliases: `vim` → `nvim`, `ls` → `eza`, `cat` → `bat`, `top` → `htop`
- `fd`: pick a directory with fzf and `cd` into it.
- `fdr`: pick a directory with fzf and reopen it in the current VSCode window. Defined only in VSCode's integrated terminal.
- The Starship prompt shows only the current directory and git status. It needs a Nerd Font for its icons.

### Neovim
- Based on LazyVim. Plugins are managed by lazy.nvim, and their versions are pinned in `lazy-lock.json`.
- Personal settings live in `lua/config/` (options, keymaps, autocmds) and `lua/plugins/`.
- Python is formatted with ruff, and Lean is supported through lean.nvim.

### Ghostty
- The config is linked to `~/Library/Application Support/com.mitchellh.ghostty/config`.
- `Cmd+arrow` moves between splits, `Cmd+Shift+arrow` resizes them, and `Cmd+W` closes one.

### Rex
Keys are set in `.config/rex/init.lua`. The theme can't be set there, so import it from `.config/rex/themes` in the app's settings.

The prefix is `Ctrl+t`.

| Key | Action |
| --- | --- |
| `prefix \|` / `prefix -` | Split right / down |
| `prefix h/j/k/l`, `Cmd+arrow` | Move between panes |
| `Cmd+Shift+arrow` | Resize pane |
| `prefix z` / `prefix x` | Zoom / close pane |
| `prefix c` / `prefix n` / `prefix p` | New / next / previous tab |
| `prefix 1`–`9` | Go to tab |
| `prefix b`, `Cmd+B` | Toggle sidebar |
| `prefix [` | Copy mode |
| `prefix r` | Reload config |

### AeroSpace
- `Alt+number` switches workspaces; `Alt+Shift+number` moves the window there and follows it.
- `Alt+Tab` goes back and forth between the last two workspaces.

| Workspace | App | Display |
| --- | --- | --- |
| `0` | (spare) | main |
| `1:Rex` | Rex | main |
| `2:Web` | Chrome | main |
| `3:PDF` | Preview | main |
| `4:Code` | VSCode | main |
| `5:Music` | Spotify | built-in |

### Others
- `.latexmkrc`: latexmk settings, with Skim as the PDF previewer
- `.Rprofile`: Japanese fonts for R plots
- `shellscript/cafd.sh`: keeps the display awake with `caffeinate`

### Not in use now
The install script still links the fish and tmux configs.
- `.config/fish`: fish, my previous shell
- `.tmux.conf`: tmux, replaced by Rex. The prefix and the main pane keys are the same.
- `shellscript/ide`: splits the tmux window into an IDE-like layout

Files
-------------
    .
    ├── .Rprofile
    ├── .config
    │   ├── aerospace
    │   ├── fish
    │   ├── ghostty
    │   ├── nvim
    │   ├── rex
    │   └── starship.toml
    ├── .latexmkrc
    ├── .tmux.conf
    ├── .zshrc
    ├── brew
    │   └── Brewfile
    ├── changelog.config.js
    ├── shellscript
    │   ├── cafd.sh
    │   ├── ide
    │   └── install_dotfiles.sh
    └── vscode
        └── settings.json
