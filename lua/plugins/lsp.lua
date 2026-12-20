local plugins = {
  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      { 'neovim/nvim-lspconfig', dependencies = { 'nvim-telescope/telescope.nvim' } },
      {
        'owallb/mason-auto-install.nvim',
        opts = {
          packages = {
            { 'roslyn-language-server', filetypes = {} },
            { 'lua-language-server', dependencies = { 'stylua' }, filetypes = {} },
            { 'netcoredbg', dependencies = {}, filetypes = {} },
          },
        },
      },
    },
    opts = {}
  },
}

local builtin = require 'telescope.builtin'
local themes = require 'telescope.themes'

vim.keymap.set('n', '<leader>q', function()
  builtin.diagnostics(themes.get_ivy {
    bufnr = 0,
    disable_coordinates = true,
    sort_by = 'severity',
  })
end, { desc = 'LSP Error List' })

vim.keymap.set('n', 'grr', function()
  builtin.lsp_references(themes.get_dropdown {
    path_display = { 'filename_first' },
  })
end, { desc = 'LSP References' })

vim.keymap.set('n', 'grd', builtin.lsp_definitions, { desc = 'LSP Definitions' })
vim.keymap.set('n', 'gri', builtin.lsp_implementations, { desc = 'LSP implementation' })
vim.keymap.set('n', 'grn', vim.lsp.buf.rename, { desc = 'LSP Rename' })
vim.keymap.set('n', 'gra', vim.lsp.buf.code_action, { desc = 'LSP Action' })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'LSP Hover' })

vim.keymap.set('n', '<leader>f', function()
  vim.cmd 'TrimTrailingWhitespace'
  vim.lsp.buf.format()
end)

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

return plugins
