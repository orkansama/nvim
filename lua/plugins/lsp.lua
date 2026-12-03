local plugins = {
  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      { 'neovim/nvim-lspconfig', dependencies = { 'nvim-telescope/telescope.nvim' } },
      { 'owallb/mason-auto-install.nvim' },
    },
    opts = {},
  },
  {
    'stevearc/conform.nvim',
    config = function()
      local conform = require 'conform'
      conform.setup {
        formatters_by_ft = {
          lua = { 'stylua' },
          cs = { lsp_format = 'prefer', name = 'roslyn_ls' },
        },
      }
    end,
  },
  {
    'folke/snacks.nvim',
    opts = {
      picker = { enabled = true },
    },
  },
}

if vim.fn.getcwd():find('api', 1, true) then
  vim.keymap.set('n', '<C-b>', '<cmd>Dotnet build default quickfix<CR>', { desc = 'dotnet build' })
end

local telescope = require 'telescope.builtin'
local telescopeThemes = require 'telescope.themes'

local telescopeOpts = {
  layout_strategy = 'vertical',
  sorting_strategy = 'ascending',
  layout_config = {
    prompt_position = 'top',
  },
}

vim.keymap.set('n', '<leader>q', function()
  telescope.diagnostics(telescopeThemes.get_ivy {
    bufnr = 0,
    disable_coordinates = true,
    sort_by = 'severity',
  })
end, { desc = 'LSP Error List' })

vim.keymap.set('n', 'grr', function()
  telescope.lsp_references(vim.deepcopy(telescopeOpts))
end, { desc = 'LSP References' })

vim.keymap.set('n', 'grd', function()
  telescope.lsp_definitions(vim.deepcopy(telescopeOpts))
end, { desc = 'LSP Definitions' })

vim.keymap.set('n', 'gri', vim.lsp.buf.implementation, { desc = 'LSP implementation' })
vim.keymap.set('n', 'grn', vim.lsp.buf.rename, { desc = 'LSP Rename' })
vim.keymap.set('n', 'gra', vim.lsp.buf.code_action, { desc = 'LSP Action' })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'LSP Hover' })

vim.keymap.set('n', '<leader>f', function()
  require('conform').format { async = true }
  vim.cmd 'TrimTrailingWhitespace'
end)

-- Misc
vim.keymap.set('n', '+g', function()
  vim.diagnostic.jump { count = 1, float = true }
  vim.cmd 'normal! zz'
end, { desc = 'Next Error' })

vim.keymap.set('n', 'üg', function()
  vim.diagnostic.jump { count = -1, float = true }
  vim.cmd 'normal! zz'
end, { desc = 'Prev Error' })

vim.diagnostic.config {
  virtual_text = true,
  signs = false,
  underline = true,
}

vim.lsp.semantic_tokens.enable(false)

vim.lsp.config('roslyn_ls', {
  settings = {
    ['csharp|background_analysis'] = {
      dotnet_analyzer_diagnostics_scope = 'openFiles',
      dotnet_compiler_diagnostics_scope = 'openFiles',
    },
  },
})
---

return plugins
