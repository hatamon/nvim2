-- lua/plugins/telescope.lua
return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = require("config.keymaps.helper").get_cmd_for("telescope"),
    keys = require("config.keymaps.helper").get_keys_for("telescope"),
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- 検索を爆速にする拡張
      { "nvim-telescope/telescope-fzf-native.nvim", build = jit.os == "Windows" and "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install" or "make" },
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      telescope.setup({
        defaults = {
          -- プレビュー窓の見た目を少しVSCodeっぽく
          layout_config = {
            horizontal = { preview_width = 0.5 },
          },
          -- ファイル検索から除外するもの
          -- Lua パターン。Windows の "\" と Linux の "/" の両方に、パス先頭と途中の両方で一致させる
          file_ignore_patterns = {
            "node_modules",
            "^%.git[/\\]",
            "[/\\]%.git[/\\]",
            "^bin[/\\]",
            "[/\\]bin[/\\]",
            "^obj[/\\]",
            "[/\\]obj[/\\]",
          },
          path_display = { "filename_first" },
        },
      })

      -- 拡張読み込み
      telescope.load_extension("fzf")
    end,
  },
}
