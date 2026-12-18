return {
  'milanglacier/minuet-ai.nvim',
  config = function()
    local function readKey()
      for line in io.lines(vim.fn.expand '~/.key') do
        return line
      end
    end

    local function readKeyTwo()
      for line in io.lines(vim.fn.expand '~/.key2') do
        return line
      end
    end

    require('minuet').setup {
      provider = 'openai_fim_compatible',
      virtualtext = {
        auto_trigger_ignore_ft = { 'gitcommit', 'terminal', 'TelescopePrompt', 'snacks_picker_input' },
        auto_trigger_ft = { '*' },
        keymap = {
          accept = '<C-y>',
          dismiss = '<C-l>',
          next = '<C-j>',
          prev = '<C-k>',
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
        openai_fim_compatible = {
          api_key = readKeyTwo,
          name = 'deepseek',
          optional = {
            max_tokens = 256,
            top_p = 0.9,
            stop = { '\n\n' },
          },
        },
      },

      presets = {
        gemini = { provider = 'gemini' },
        deepseek = { provider = 'openai_fim_compatible' },
      },
    }
  end,
}
