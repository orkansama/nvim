local plugins = {
  {
    'lewis6991/gitsigns.nvim',
    config = function()
      local gitsigns = require 'gitsigns'
      gitsigns.setup {
        signs = {
          add = { text = '+' },
          change = { text = '┃' },
          delete = { text = '-' },
          topdelete = { text = '‾' },
          changedelete = { text = '~' },
          untracked = { text = '┆' },
        },
        signs_staged = {
          add = { text = '+' },
          change = { text = '┃' },
          delete = { text = '-' },
          topdelete = { text = '‾' },
          changedelete = { text = '~' },
          untracked = { text = '┆' },
        },
        watch_gitdir = {
          enable = true,
          follow_files = true,
        },
        attach_to_untracked = true,
        sign_priority = 1,
        update_debounce = 100,
        status_formatter = nil,
      }
    end,
  },
  {
    'LionyxML/gitlineage.nvim',
    config = function()
      require('gitlineage').setup {
        keymap = false,
        keys = {
          next_commit = '+h',
          prev_commit = 'üh',
        },
      }
    end,
  },
  {
    {
      'f-person/git-blame.nvim',
      config = function()
        vim.g.gitblame_date_format = '%r %X'
        vim.g.gitblame_message_when_not_committed = 'Not Commited Yet'
        vim.g.gitblame_display_virtual_text = 0
        vim.g.gitblame_delay = 1
        vim.g.gitblame_message_template = '<author> (<date>)'
      end,
    },
  },
}

vim.keymap.set({ 'n' }, '<leader>gl', '<cmd>GitLineage <CR>', { desc = 'View Line History' })
vim.keymap.set({ 'v' }, '<leader>gl', ':GitLineage<CR>', { desc = 'Git Line History' })
vim.keymap.set('n', '<leader>gh', '<cmd>%GitLineage<CR>', { desc = 'Git File History' })

vim.keymap.set({ 'n' }, '<leader>gb', function()
  local outputTable = vim.fn.systemlist 'git branch'
  local snacks = require 'snacks'
  snacks.picker.select(outputTable, {
    prompt = ' Select Branch',
  }, function(value)
    if value == nil then
      return vim.notify('No Branch, aborting', 3)
    end
    local selectedActiveBranch = vim.startswith(value, '*')
    if selectedActiveBranch then
      return vim.notify('Cant compare with active branch', 3)
    else
      vim.cmd('Gitsigns diffthis ' .. value)
    end
  end)
end, { desc = 'Open Branch Comparison' })

vim.keymap.set({ 'n' }, '<leader>gc', function()
  for _, buffer in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_get_name(buffer):find 'gitsigns' then
      vim.api.nvim_buf_delete(buffer, { force = true })
    end
  end
end, { desc = 'Close Branch Comparison' })

vim.keymap.set('n', '+h', function()
  vim.cmd 'Gitsigns nav_hunk next'
  vim.defer_fn(function()
    vim.cmd 'normal! zz'
  end, 50)
end, { desc = 'Next Hunk' })

vim.keymap.set('n', 'üh', function()
  vim.cmd 'Gitsigns nav_hunk prev'
  vim.defer_fn(function()
    vim.cmd 'normal! zz'
  end, 50)
end, { desc = 'Previous Hunk' })

return plugins
