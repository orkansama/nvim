return {
  'mfussenegger/nvim-dap',
  dependencies = {
    {
      'rcarriga/nvim-dap-ui',
      dependencies = {
        'nvim-neotest/nvim-nio',
      },
    },
  },

  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    dap.adapters.coreclr = {
      type = 'executable',
      command = 'netcoredbg',
      args = { '--interpreter=vscode' },
    }

    dap.configurations.cs = {
      {
        name = '.NET Core Attach',
        type = 'coreclr',
        request = 'attach',
        processId = function()
          local cwd = vim.uv.cwd()
          return require('dap.utils').pick_process {
            filter = function(proc)
              return vim.startswith(proc.name, cwd)
            end,
            label = function(proc)
              return vim.fs.basename(proc.name)
            end,
          }
        end,
      },
    }

    vim.fn.sign_define('DapBreakpoint', { text = '', texthl = 'DiagnosticError' })
    vim.fn.sign_define('DapStopped', { text = '→', texthl = 'DiagnosticError' })
    vim.fn.sign_define('DapBreakpointRejected', { text = 'R', texthl = 'DiagnosticError' })

    -- fallback means "for all adapters"
    dap.defaults.fallback.terminal_win_cmd = function()
      return vim.api.nvim_create_buf(false, true)
    end

    dapui.setup {
      layouts = {
        {
          elements = {
            { id = 'breakpoints', size = 0.20 },
            { id = 'scopes', size = 0.50 },
          },
          position = 'bottom',
          size = 20,
        },
      },
    }

    dap.listeners.before.attach.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.launch.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated.dapui_config = function()
      dapui.close()
    end
    dap.listeners.before.event_exited.dapui_config = function()
      dapui.close()
    end

    require 'debug.dap-keymaps'()
  end,
}
