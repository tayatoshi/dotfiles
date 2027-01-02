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
