return {
  'milanglacier/minuet-ai.nvim',
  config = function()
    local function readKey()
      for line in io.lines(vim.fn.expand '~/.key') do
        return line
      end
    end

    require('minuet').setup {
      provider = 'gemini',
      virtualtext = {
        auto_trigger_ft = {},
        keymap = {
          accept = '<C-y>',
          dismiss = '<C-l>',
          next = '+y',
          prev = 'üy',
        },
      },

      provider_options = {
        gemini = {
          model = 'gemini-3.1-flash-lite',
          stream = true,
          api_key = readKey,
          end_point = 'https://generativelanguage.googleapis.com/v1beta/models',
          optional = {
            generationConfig = {
              maxOutputTokens = 256,
              thinkingConfig = { thinkingLevel = 'minimal' },
            },
          },
        },
      },
    }
  end,
}
