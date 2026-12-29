-- lua/plugins/git.lua
return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      -- サインの見た目設定（Cursor/VSCode風）
      signs = {
        add = { text = "┃" },
        change = { text = "┃" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked = { text = "┆" },
      },
    },
  },
}
