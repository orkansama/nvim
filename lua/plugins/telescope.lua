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
            auto_validate = false,
            matcher = 'fuzzy',
            hide_current_buffer = true,
            show_unindexed = false,
          },
        },
      }
      telescope.load_extension 'fzf'
      telescope.load_extension 'frecency'

      local builtin = require 'telescope.builtin'
      local themes = require 'telescope.themes'

      vim.keymap.set('n', '<leader>sf', function()
        builtin.find_files(themes.get_dropdown {
          previewer = false,
          path_display = { 'filename_first' },
        })
      end, { desc = 'Search Find Files' })

      vim.keymap.set('n', '<leader>sc', builtin.resume, { desc = 'Search Resume' })

      vim.keymap.set('n', '<leader>s.', function()
        builtin.buffers(themes.get_dropdown {
          previewer = false,
          path_display = { 'filename_first' },
        })
      end, { desc = 'Search Open Buffers' })

      vim.keymap.set('n', '<leader>sb', function()
        builtin.current_buffer_fuzzy_find(themes.get_cursor { layout_config = { width = 150 } })
      end, { desc = 'Search Current Buffer' })

      vim.keymap.set('n', '<leader>sr', function()
        vim.cmd ':Telescope frecency workspace=CWD theme=dropdown'
      end, { desc = 'Search Recent Files' })

      vim.keymap.set('n', '<leader>sm', builtin.treesitter, { desc = 'Treesitter symbols' })

      vim.keymap.set('n', '<leader>sw', function()
        builtin.live_grep { additional_args = { '--fixed-strings' } }
      end, { desc = 'Search Live Grep exact string' })

      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Search Live Grep' })

      vim.keymap.set('n', '<leader>sh', function()
        builtin.help_tags(themes.get_dropdown())
      end, { desc = 'Search Help Pages' })
    end,
  },
}
