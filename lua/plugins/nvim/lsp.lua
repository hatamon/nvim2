-- lua/plugins/lsp.lua
--
--                 ┌─────────────────┐
--                 │ Neovim LSP Core │
--                 └────────┬────────┘
--                          │
--            vim.lsp.config / enable
--                          │
--         ┌────────────────┼──────────────┐
--         │                │              │
--   nvim-lspconfig    conform.nvim   nvim-lint
--  (LSP定義集)      (外部formatter)  (eslint_d)
--         │                │              │
--         └────────┬───────┴──────────────┘
--                  │
--              mason.nvim
--                  │
--      ┌───────────┴───────────┐
--      │                       │
-- mason-lspconfig      mason-tool-installer
-- (LSP install)        (formatter/linter install)

return {
  {
    "mason-org/mason.nvim",
    opts = {
      registries = {
        "github:mason-org/mason-registry", -- 標準
        "github:Crashdummyy/mason-registry", -- Roslyn 用の裏ルート！
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
          },
        },
      })
    end,
  },
  {
    -- nvim-lspconfig の config のあとで enable する
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    opts = {
      ensure_installed = { "ts_ls", "lua_ls" },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = { "tree-sitter-cli", "stylua", "prettier", "eslint_d" },
    },
  },
  {
    "seblyng/roslyn.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    opts = {
      -- Neovim 側の didChangeWatchedFiles を抑え、Roslyn に任せる（二重監視の削減）
      filewatching = "roslyn",
    },
    config = function(_, opts)
      require("roslyn").setup(opts)
      -- 巨大ソリューションで既定の fullSolution 解析が UI を重くしやすい → 開いているファイルのみ
      vim.lsp.config("roslyn", {
        settings = {
          ["csharp|background_analysis"] = {
            dotnet_analyzer_diagnostics_scope = "openFiles",
            dotnet_compiler_diagnostics_scope = "openFiles",
          },
          ["csharp|code_lens"] = {
            dotnet_enable_references_code_lens = false,
            dotnet_enable_tests_code_lens = false,
          },
        },
      })
    end,
  },
}
