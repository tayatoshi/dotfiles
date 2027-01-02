-- Rex のキー設定
-- https://www.superlogical.com/rex/docs/customize/keyboard-shortcuts
-- 見た目(テーマ・フォントなど)はこのファイルでは設定できない

-- --- prefix (tmux と同じ ctrl+t) ---
local prefix = "ctrl+t>"

-- ctrl+t を 2 回で、プログラムに ctrl+t をそのまま送る
rex.bind(prefix .. "ctrl+t", "pane.send_key", { key = "ctrl+t" })

-- 設定の再読み込み
rex.bind(prefix .. "r", "client.config.reload")

-- ペイン分割: | で左右、- で上下(\ は shift なしの |)
rex.bind(prefix .. "shift+\\", "pane.split", { direction = "right" })
rex.bind(prefix .. "\\", "pane.split", { direction = "right" })
rex.bind(prefix .. "-", "pane.split", { direction = "down" })

-- ペイン移動: hjkl
rex.bind(prefix .. "h", "pane.focus", { direction = "left" })
rex.bind(prefix .. "j", "pane.focus", { direction = "down" })
rex.bind(prefix .. "k", "pane.focus", { direction = "up" })
rex.bind(prefix .. "l", "pane.focus", { direction = "right" })

-- ペイン操作
rex.bind(prefix .. "z", "pane.zoom")
rex.bind(prefix .. "x", "pane.close")
rex.bind(prefix .. "[", "pane.copy_mode.enter")

-- タブ
rex.bind(prefix .. "c", "client.tab.new")
rex.bind(prefix .. "n", "client.tab.next")
rex.bind(prefix .. "p", "client.tab.previous")
for i = 1, 9 do
  rex.bind(prefix .. i, "client.tab.goto", { index = i })
end

-- セッションの一覧から切り替え(tmux の prefix s と同じ)
rex.bind(prefix .. "s", "session.switch")

-- --- 開閉できるペイン ---
local TERMINAL = "com.superlogical.terminal"

-- 今のタブに label のペインがあれば閉じ、なければ open で開いて label を付ける
-- open(window_id, cwd) は new_split / new_layer の戻り値をそのまま返す
local function toggle_block(ctx, label, open)
  local list, err = rex.session.list_blocks{}
  if err ~= nil then error(err, 0) end

  local window_id
  for _, b in ipairs(list.blocks) do
    if b.block_id == ctx.block_id then window_id = b.window_id end
  end
  for _, b in ipairs(list.blocks) do
    if b.label == label and b.window_id == window_id then
      local _, close_err = rex.call("block.close", {
        session_id = ctx.session_id,
        block_id   = b.block_id,
      })
      if close_err ~= nil then error(close_err, 0) end
      return
    end
  end

  -- zsh は pwd を Rex に通知しないので、動いているプロセスの cwd を使う
  local proc = rex.block.call(TERMINAL, "process", { block_id = ctx.block_id })
  local cwd = proc and proc.foreground and proc.foreground.cwd

  local opened, open_err = open(window_id, cwd)
  if open_err ~= nil then error(open_err, 0) end
  local _, label_err = rex.session.set_block_label{
    block_id = opened.block_ids[1],
    label    = label,
  }
  if label_err ~= nil then error(label_err, 0) end
end

-- hunk diff を右に開く / 閉じる
rex.action{
  name  = "hunk_diff",
  title = "Git: Toggle Hunk Diff",
  run   = function(ctx, args)
    toggle_block(ctx, "hunk-diff", function(_, cwd)
      return rex.session.new_split{
        anchor_id = ctx.block_id,
        direction = "horizontal",
        side      = "after",
        focus     = true,
        layout    = rex.layout.block{
          flavor  = TERMINAL .. ".shell",
          options = { command = { "hunk", "diff", "--watch" }, cwd = cwd },
        },
      }
    end)
  end,
}
rex.bind(prefix .. "g", "hunk_diff")

-- 小窓のシェルを開く / 閉じる(閉じると中のプログラムも終わる)
rex.action{
  name  = "float_shell",
  title = "Toggle Floating Shell",
  run   = function(ctx, args)
    toggle_block(ctx, "float-shell", function(window_id, cwd)
      return rex.session.new_layer{
        window_id = window_id,
        bounds    = { 0.1, 0.1, 0.8, 0.8 }, -- 左, 上, 幅, 高さ(画面に対する割合)
        focus     = true,
        layout    = rex.layout.block{
          flavor  = TERMINAL .. ".shell",
          options = { cwd = cwd },
        },
      }
    end)
  end,
}
rex.bind(prefix .. "f", "float_shell")

-- サイドバーの表示切り替え
rex.bind(prefix .. "b", "client.sidebar.toggle")
rex.bind("cmd+b", "client.sidebar.toggle")

-- --- Ghostty と同じキー(Rex の既定を上書き) ---
for _, dir in ipairs({ "left", "right", "up", "down" }) do
  -- cmd+矢印: ペイン移動
  rex.bind("cmd+" .. dir, "pane.focus", { direction = dir })
  -- cmd+shift+矢印: ペインのサイズ変更
  rex.bind("cmd+shift+" .. dir, "pane.resize", { direction = dir })
end
