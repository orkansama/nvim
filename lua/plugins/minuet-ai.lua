return {
  'milanglacier/minuet-ai.nvim',
  config = function()
    local function readKey()
      for line in io.lines(vim.fn.expand '~/.claudekey') do
        return line
      end
    end

    require('minuet').setup {
      provider = 'claude',
      virtualtext = {
        debounce = 0,
        auto_trigger_ft = { '*' },
        keymap = {
          accept = '<C-y>',
          dismiss = '<C-l>',
          next = '+v',
          prev = 'üv',
        },
      },
      provider_options = {
        claude = {
          max_tokens = 256,
          model = 'claude-haiku-5-5',
          stream = true,
          api_key = readKey,
          end_point = 'https://api.anthropic.com/v1/messages',
          optional = {
            thinking = { type = 'disabled' },
          },
          transform = {},
        },
      },
    }
  end,
}
