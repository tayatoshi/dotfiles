#!/bin/bash
# Claude Code のステータスライン。見た目は starship.toml の claude-code プロファイルで決める
input=$(cat)
# starship は JSON のディレクトリを見ないので、先に移動しておく
dir=$(jq -r '.workspace.current_dir // .cwd // empty' <<<"$input")
[ -n "$dir" ] && cd "$dir" 2>/dev/null
# セッションの経過時間(1時間未満は 12m、以降は 1h05m)
ms=$(jq -r '.cost.total_duration_ms // empty | floor' <<<"$input")
if [ -n "$ms" ]; then
  m=$((ms / 60000))
  if [ "$m" -ge 60 ]; then
    CLAUDE_DURATION=$(printf '%dh%02dm' $((m / 60)) $((m % 60)))
  else
    CLAUDE_DURATION="${m}m"
  fi
  export CLAUDE_DURATION
fi
# add_newline による先頭の空行を取り除く
starship statusline claude-code <<<"$input" | sed '/./,$!d'
