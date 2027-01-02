dotfiles
========

macOS用のdotfilesです。

| 役割 | ツール |
| --- | --- |
| シェル | zsh + [Starship](https://starship.rs/) |
| エディタ | Neovim（[LazyVim](https://www.lazyvim.org/)） |
| ターミナル | Rex |
| ウィンドウマネージャ | AeroSpace |
| ウィンドウの枠線 | [JankyBorders](https://github.com/FelixKratz/JankyBorders) |

NeovimとRexのテーマはTokyoNightです。Starshipのプロンプトもそれに合わせた配色にしています。

セットアップ
-------------
```bash
git clone https://github.com/tayatoshi/dotfiles.git
cd dotfiles
brew bundle --file=brew/Brewfile
./shellscript/install_dotfiles.sh
```

`install_dotfiles.sh` はシンボリックリンクを張るスクリプトで、リポジトリをどこにcloneしても動きます。`.claude/settings.json` だけはリンクせずにコピーします。
リンク先に実体のファイルやディレクトリがある場合は、`<path>.bak` に退避してからリンクを張ります。

`.zshrc`、`.latexmkrc`、`vscode/settings.json` はスクリプトではリンクされません。`.zshrc` をリンクするには、リポジトリのルートで次を実行します。
```bash
ln -s "$PWD/.zshrc" ~/.zshrc
```

次のものはBrewfileに入っていないので、別途インストールが必要です。
- Starship（`.zshrc` で使用）
- fzf（`fd` と `fdr` で使用）
- Rex

ツール
-------------
### zsh
- エイリアス: `vim` → `nvim`、`ls` → `eza`、`cat` → `bat`、`top` → `htop`
- `fd`: fzfでディレクトリを選んで `cd` する。
- `fdr`: fzfでディレクトリを選び、今のVSCodeウィンドウで開き直す。VSCodeの統合ターミナルでのみ定義される。
- Starshipのプロンプトには、現在のディレクトリとgitの情報だけを表示する。アイコンの表示にはNerd Fontが必要。
- Claude Codeのステータスラインも同じ見た目にしている（`jq` が必要）。

### Claude Code
- `.claude/settings.json`: ステータスラインと、読み取りやコマンドの禁止リスト（`permissions.deny`）などの設定
- ステータスラインは `~/dotfiles/shellscript/claude-statusline.sh` を呼ぶので、リポジトリは `~/dotfiles` に置く。
- Claude Codeがこのファイルを書き換えるため、リンクではなくコピーする。`~/.claude/settings.json` を変えたら、リポジトリのルートで次を実行して取り込む。
```bash
cp ~/.claude/settings.json .claude/settings.json
```

### Neovim
- LazyVimがベース。プラグインはlazy.nvimで管理し、バージョンは `lazy-lock.json` で固定している。
- 個人の設定は `lua/config/`（オプション、キーマップ、autocmd）と `lua/plugins/` にある。
- Pythonはruffで整形する。Leanはlean.nvimで対応している。

### Rex
キー設定は `.config/rex/init.lua` にあります。テーマはこのファイルでは設定できないので、アプリの設定画面で `.config/rex/themes` から読み込みます。

prefixは `Ctrl+t` です。

| キー | 動作 |
| --- | --- |
| `prefix \|` / `prefix -` | 右 / 下に分割 |
| `prefix h/j/k/l`、`Cmd+矢印` | ペインを移動 |
| `Cmd+Shift+矢印` | ペインのサイズを変更 |
| `prefix z` / `prefix x` | ペインをズーム / 閉じる |
| `prefix c` / `prefix n` / `prefix p` | 新しいタブ / 次のタブ / 前のタブ |
| `prefix 1`〜`9` | 番号のタブに移動 |
| `prefix s` | セッションの一覧から切り替え |
| `prefix g` | `hunk diff --watch` を右に開く / 閉じる |
| `prefix f` | 小窓のシェルを開く / 閉じる |
| `prefix b`、`Cmd+B` | サイドバーの表示切り替え |
| `prefix [` | コピーモード |
| `prefix r` | 設定の再読み込み |

### AeroSpace
- `Alt+数字` でワークスペースを切り替える。`Alt+Shift+数字` でウィンドウを送り、一緒に移動する。
- `Alt+Tab` で直前のワークスペースと往復する。

| ワークスペース | アプリ | ディスプレイ |
| --- | --- | --- |
| `0` | （空き） | メイン |
| `1:Rex` | Rex | メイン |
| `2:Web` | Chrome | メイン |
| `3:PDF` | プレビュー | メイン |
| `4:Code` | VSCode | メイン |
| `5:Music` | Spotify | 内蔵 |

### JankyBorders
- アクティブウィンドウの枠線をRexのテーマの緑（`#c3e88d`）で表示する。設定は `.config/borders/bordersrc`。

### その他
- `.latexmkrc`: latexmkの設定。PDFの表示にはSkimを使う。
- `.Rprofile`: Rのグラフで日本語フォントを使うための設定
- `shellscript/cafd.sh`: `caffeinate` でディスプレイのスリープを防ぐ。

### 今は使っていないもの
fish、Ghostty、tmuxの設定は、今もインストールスクリプトでリンクされます。
- `.config/fish`: 以前使っていたシェル
- `.config/ghostty`: 以前使っていたターミナル。Rexに移行した。リンク先は `~/Library/Application Support/com.mitchellh.ghostty/config`。
- `.tmux.conf`: tmuxの設定。Rexに移行した。prefixと主なペイン操作のキーはRexと同じ。
- `shellscript/ide`: tmuxのウィンドウをIDE風に分割する。

ファイル構成
-------------
    .
    ├── .Rprofile
    ├── .claude
    │   └── settings.json
    ├── .config
    │   ├── aerospace
    │   ├── borders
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
    │   ├── claude-statusline.sh
    │   ├── ide
    │   └── install_dotfiles.sh
    └── vscode
        └── settings.json
