return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      json = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      markdown = { "prettier" },
      yaml = { "prettier" },
      lua = { "stylua" },
      cs = { lsp_format = "fallback" },
      -- ほか必要に応じて
    },
    -- prettier は conform の標準設定が node_modules 内を優先し、なければ PATH のものを使う
  },
}
