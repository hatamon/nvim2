-- lua/plugins/lint.lua
return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")

    local function get_cwd()
      -- 現在のバッファがあるディレクトリから、.eslintrcを探してその場所をcwdにする
      local found = vim.fs.find({
        ".eslintrc",
        ".eslintrc.js",
        ".eslintrc.json",
        "eslint.config.js",
        "package.json",
      }, { upward = true, path = vim.api.nvim_buf_get_name(0) })[1]
      if not found then
        return vim.uv.cwd()
      end
      return vim.fs.dirname(found)
    end

    lint.linters_by_ft = {
      javascript = { "eslint_d" },
      typescript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      typescriptreact = { "eslint_d" },
    }

    -- 保存時、読み込み時、インサートを抜けた時に実行
    local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
    vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
      group = lint_augroup,
      callback = function()
        -- nvim-lint の cwd は文字列のみ対応なので、実行のたびに計算して渡す
        lint.try_lint(nil, { cwd = get_cwd() })
      end,
    })
  end,
}
