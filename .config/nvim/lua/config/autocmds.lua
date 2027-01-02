-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- texファイルでは \alpha などを記号に変換せず、そのまま表示する
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "tex", "plaintex", "latex" },
  callback = function()
    vim.opt_local.conceallevel = 0
  end,
})

-- 外部(Claude Codeなど)で変更されたファイルを2秒ごとに確認して読み込み直す
-- 未保存の変更があるバッファは上書きされない
local reload_timer = assert(vim.uv.new_timer())
reload_timer:start(
  2000,
  2000,
  vim.schedule_wrap(function()
    if vim.fn.mode() == "n" and vim.fn.getcmdwintype() == "" then
      vim.cmd("silent! checktime")
    end
  end)
)
