return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons', 'f-person/git-blame.nvim' },
    config = function()
      function buffer_is_not_terminal()
        return vim.bo[0].buftype ~= 'terminal'
      end

      function count_lines_in_current_buffer()
        return vim.api.nvim_buf_line_count(0)
      end

      function get_last_search_from_register()
        local last_search = vim.fn.getreg '/'
        return last_search
      end

      function check_if_api_session_is_active()
        local debugger_window_name = 'term://.*dotnet'

        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          local buf_name = vim.api.nvim_buf_get_name(buf)

          if buf_name:find(debugger_window_name) then
            return true
          end
        end
      end

      function DictionaryIsActive()
        return vim.o.spell
      end

      function DictionaryIsInactive()
        return not vim.o.spell
      end

      function GetCurrentSpellLang()
        return vim.bo.spelllang
      end

      function dap_ui_attached()
        if not package.loaded.dap then
          return false
        end

        local session = require('dap').session()
        return session ~= nil
      end

      local git_blame = require 'gitblame'
      local cattpuccinPalette = require('catppuccin.palettes').get_palette()

      require('lualine').setup {
        options = {
          component_separators = '',
          section_separators = { left = '', right = '' },
          refresh = {
            tabline = 1,
          },
        },
        sections = {
          lualine_a = {
            {
              function()
                return ''
              end,
              cond = check_if_api_session_is_active,
              color = 'lualine_c_normal',
            },
            {
              function()
                return ''
              end,
              cond = dap_ui_attached,
              color = 'lualine_c_normal',
            },
          },
          lualine_b = {
            { 'diagnostics', separator = { left = '', right = '' } },
            { 'branch', separator = { left = '', right = '' } },
          },
          lualine_c = {
            '%=',
          },
          lualine_x = {
            { git_blame.get_current_blame_text, cond = git_blame.is_blame_text_available, color = { fg = cattpuccinPalette.text } },
          },
          lualine_y = {
            { get_last_search_from_register, color = { fg = cattpuccinPalette.mauve, gui = 'bold' } },
            { 'searchcount', color = { fg = cattpuccinPalette.mauve, gui = 'bold' }, padding = { left = 0 } },
            {
              function()
                return count_lines_in_current_buffer()
              end,
              separator = { left = '', right = '' },
              cond = buffer_is_not_terminal,
            },
            {
              function()
                return '󱓳'
              end,
              cond = DictionaryIsActive,
              color = { fg = cattpuccinPalette.green },
              separator = { left = '', right = '' },
            },
            {
              function()
                return '󰪗'
              end,
              cond = DictionaryIsInactive,
              color = { fg = cattpuccinPalette.red },
              separator = { left = '', right = '' },
            },
            {
              GetCurrentSpellLang,
              cond = DictionaryIsActive,
              color = { fg = cattpuccinPalette.green },
              padding = { left = 0, right = 0 },
            },
            { 'filetype', separator = { right = '' }, left_padding = 2 },
          },
          lualine_z = {},
        },
        tabline = {
          lualine_c = {
            '%=',
            {
              'filename',
              path = 1,
            },
          },
        },
        extensions = {},
      }
    end,
  },
}
