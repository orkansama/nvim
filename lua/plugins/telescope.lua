return {
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-frecency.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
      local telescope = require 'telescope'

      telescope.setup {
        extensions = {
          fzf = {},
          frecency = {
            matcher = 'fuzzy',
            hide_current_buffer = true,
            show_unindexed = false,
          },
        },
      }
      telescope.load_extension 'fzf'
      telescope.load_extension 'frecency'

      local builtin = require 'telescope.builtin'
      local sorter = require 'telescope.sorters'
      local themes = require 'telescope.themes'

      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = 'Search Find Files' })
      vim.keymap.set('n', '<leader>sc', builtin.resume, { desc = 'Search Resume' })
      vim.keymap.set('n', '<leader>s.', builtin.buffers, { desc = 'Search Open Buffers' })

      vim.keymap.set('n', '<leader>sb', function()
        builtin.current_buffer_fuzzy_find(themes.get_cursor { layout_config = { width = 150 } })
      end, { desc = 'Search Current Buffer' })

      vim.keymap.set('n', '<leader>sr', function()
        vim.cmd ':Telescope frecency workspace=CWD theme=dropdown'
      end, { desc = 'Search Recent Files' })

      vim.keymap.set('n', '<leader>sm', builtin.treesitter, { desc = 'Treesitter symbols' })

      vim.keymap.set('n', '<leader>sM', function()
        builtin.treesitter {
          sorter = sorter.get_substr_matcher(),
          prompt_title = 'Treesitter (Sorted by Line Number)',
        }
      end, { desc = 'Treesitter symbols by line number' })

      vim.keymap.set('n', '<leader>sG', function()
        builtin.live_grep { additional_args = { '--fixed-strings' } }
      end, { desc = 'Search Live Grep exact string' })

      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Search Live Grep' })

      vim.keymap.set('n', '<leader>sh', function()
        builtin.help_tags(themes.get_dropdown())
      end, { desc = 'Search Help Pages' })

      vim.keymap.set({ 'n', 'v' }, '<leader>ss', function()
        require('telescope.builtin').grep_string { word_match = '-w' }
      end, { desc = 'Find exact word under cursor' })
    end,
  },
}
