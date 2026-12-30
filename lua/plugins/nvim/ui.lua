-- lua/plugins/ui.lua (lazy.nvim用)
local function delete_buffer(bufnr)
  require("snacks").bufdelete(bufnr)
end

return {
  -- File Tree
  {
    "nvim-neo-tree/neo-tree.nvim",
    cmd = require("config.keymaps.helper").get_cmd_for("neotree"),
    keys = require("config.keymaps.helper").get_keys_for("neotree"),
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        window = {
          width = 30,
        },
        filesystem = {
          -- ここが同期の肝！
          follow_current_file = {
            enabled = true, -- これを true にすると同期が始まるよ
            leave_dirs_open = false, -- trueにすると、一度開いたフォルダを閉じずに残すよ
          },
          -- C# の bin/obj や巨大ツリーでは OS ウォッチャーが負荷になりやすい（既定の neo-tree は false）
          use_libuv_file_watcher = false,
          -- hide_gitignored=true（既定）だと git ls-files --ignored が同期実行され、巨大リポで固まる（ls-files.lua）
          filtered_items = {
            hide_gitignored = false,
            -- ビルド成果物はツリー上もスキャン対象から外し、表示・走査コストを抑える
            never_show_by_pattern = {
              "**/bin/**",
              "**/obj/**",
              "**/packages/**",
            },
          },
          -- Neotree コマンド経由の初回もディレクトリ操作を非同期にし、表示までの待ちを減らす
          async_directory_scan = "always",
        },
      })
    end,
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
        },
      })
    end,
  },

  -- tab
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          numbers = "ordinal",
          diagnostics = "nvim_lsp", -- 後でLSPを入れた時にエラーが出るように
          separator_style = "slant",
          offsets = {
            {
              filetype = "neo-tree",
              text = "File Explorer",
              text_align = "left",
              separator = true,
            },
          },
          close_command = delete_buffer,
          right_mouse_command = delete_buffer,
        },
      })
    end,
  },

  -- indent
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      local ibl = require("ibl")

      ibl.setup({
        -- 縦線の文字（Cursorっぽく細い線）
        indent = {
          char = "╎", -- 他にも "▏", "┆", "┊" など好みで選べるよ
        },
        -- 空行にも線を表示するか
        scope = {
          enabled = true, -- 今いる階層を強調
          show_start = false,
          show_end = false,
        },
      })
    end,
  },

  -- which-key
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      -- アイコン設定（Nerd Fontsが入ったから綺麗に出るよ！）
      icons = {
        group = "󰾆 ",
        rules = false,
      },
      plugins = {
        registers = false, -- これでレジスタが出なくなるよ！
        -- ついでにこれもいらないなら false にしちゃおう
        marks = false, -- マーク一覧
        spelling = false, -- スペルチェック候補
      },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)

      -- v3 の新しい書き方: add を使ってグループを定義
      wk.add({
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git" },
        { "<leader>c", group = "Code" },
        { "<leader>x", desc = "Close Buffer" }, -- 直接説明も書ける
      })
    end,
  },
}
