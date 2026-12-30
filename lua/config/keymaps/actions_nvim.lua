local function utils()
  return require("config.keymaps.actions_utils")
end

local function picker(source)
  return function()
    require("snacks").picker[source]()
  end
end

-- snacks のターミナルは cwd ごとに別物になるため、開いた時の cwd を覚えておき、:cd 後も同じものを開閉する
local terminal_cwd
local function toggle_terminal()
  local terminal = require("snacks").terminal
  if #terminal.list() == 0 then
    terminal_cwd = vim.fn.getcwd()
  end
  terminal.toggle(nil, { cwd = terminal_cwd })
end

return {
  general = {
    actions = {
      window_left = "<C-w>h",
      window_below = "<C-w>j",
      window_above = "<C-w>k",
      window_right = "<C-w>l",
      yank = utils().yank,
      branch_paste_current = utils().paste_current_branch,
      register_paste = utils().paste_from_register,
      signature_help = "<cmd>lua vim.lsp.buf.signature_help()<cr>",
    },
  },
  bufferline = {
    cmd = { "BufferLineCycleNext", "BufferLineCyclePrev" },
    actions = {
      buffer_next = "<cmd>BufferLineCycleNext<cr>",
      buffer_prev = "<cmd>BufferLineCyclePrev<cr>",
    },
  },
  terminal = {
    actions = {
      terminal_toggle = toggle_terminal,
      terminal_normal = "<C-\\><C-n>",
    },
  },
  picker = {
    actions = {
      find_files = picker("files"),
      live_grep = picker("grep"),
      grep_string = picker("grep_word"),
      buffers = picker("buffers"),
      help_tags = picker("help"),
      oldfiles = picker("recent"),
      resume = picker("resume"),
    },
  },
  neotree = {
    cmd = { "Neotree" },
    actions = {
      explorer_toggle = "<cmd>Neotree toggle<cr>",
      explorer_focus = "<cmd>Neotree focus<cr>",
    },
  },
  bufdelete = {
    actions = {
      buffer_delete = function()
        require("snacks").bufdelete()
      end,
      buffer_delete_all = function()
        require("snacks").bufdelete.all()
      end,
      buffer_delete_others = function()
        require("snacks").bufdelete.other()
      end,
    },
  },
  lsp = {
    actions = {
      buffer_format = "<cmd>lua require('conform').format({ timeout_ms = 5000 })<cr>",
      definition_go = "<cmd>lua vim.lsp.buf.definition()<cr>",
      implementation_go = picker("lsp_implementations"),
      find_references = picker("lsp_references"),
      hover = "<cmd>lua vim.lsp.buf.hover()<cr>",
      rename = "<cmd>lua vim.lsp.buf.rename()<cr>",
      code_action = "<cmd>lua vim.lsp.buf.code_action()<cr>",
      diagnostic_current_line = "<cmd>lua vim.diagnostic.open_float()<cr>",
      diagnostic_current_buffer = picker("diagnostics"),
      diagnostic_prev_error = function()
        vim.diagnostic.jump({ count = -1 })
      end,
      diagnostic_next_error = function()
        vim.diagnostic.jump({ count = 1 })
      end,
    },
  },
  git = {
    actions = {
      git_next_hunk = "<cmd>lua require('gitsigns').next_hunk()<cr>",
      git_prev_hunk = "<cmd>lua require('gitsigns').prev_hunk()<cr>",
      git_preview_hunk = "<cmd>lua require('gitsigns').preview_hunk()<cr>",
      git_blame_line = "<cmd>lua require('gitsigns').blame_line()<cr>",
      git_diffthis = "<cmd>lua require('gitsigns').diffthis()<cr>",
      git_reset_hunk = "<cmd>lua require('gitsigns').reset_hunk()<cr>",
    },
  },
}
