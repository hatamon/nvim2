-- lua/plugins/snacks.lua
-- 検索 (picker) / ターミナル (terminal) / バッファ削除 (bufdelete) をまとめて担当する
local helper = require("config.keymaps.helper")

-- 検索結果から除外するディレクトリ
local excluded_dirs = { "node_modules", ".git", "bin", "obj" }

-- rg / fd を使わない検索（LSP の参照や最近のファイルなど）には exclude が効かないので、パスを見て除外する
local function drop_excluded(item)
  local file = item.file
  if type(file) ~= "string" then
    return
  end
  local path = "/" .. file:gsub("\\", "/")
  for _, dir in ipairs(excluded_dirs) do
    if path:find("/" .. dir .. "/", 1, true) then
      return false
    end
  end
end

local keys = {}
for _, group in ipairs({ "picker", "terminal", "bufdelete" }) do
  vim.list_extend(keys, helper.get_keys_for(group))
end

return {
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 900, -- colorscheme の次に読み込む
    keys = keys,
    opts = {
      picker = {
        ui_select = false, -- vim.ui.select は標準のまま使う
        exclude = vim.tbl_map(function(dir)
          return dir .. "/" -- 末尾の "/" でディレクトリだけに一致させる
        end, excluded_dirs),
        formatters = {
          file = { filename_first = true },
        },
        layout = {
          -- 入力欄が下にくる配置。幅が狭いときは縦並びにする
          preset = function()
            return vim.o.columns >= 120 and "telescope" or "vertical"
          end,
        },
        sources = {
          grep_word = { args = {} }, -- 既定の単語単位一致をやめ、部分一致で探す
          diagnostics = { filter = { cwd = false }, transform = drop_excluded }, -- cwd の外も表示する
          buffers = { transform = drop_excluded },
          recent = { transform = drop_excluded },
          lsp_references = { transform = drop_excluded },
          lsp_implementations = { transform = drop_excluded },
        },
      },
      terminal = {
        win = {
          position = "float",
          border = "rounded", -- 角丸でおしゃれに
          backdrop = false,
          keys = {
            term_normal = false, -- <Esc> 2連打はターミナル内のアプリに渡す（ノーマルモードへは <C-]>）
          },
        },
      },
    },
  },
}
