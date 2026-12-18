return {
  'GustavEikaas/easy-dotnet.nvim',
  dependencies = { 'nvim-lua/plenary.nvim', 'folke/snacks.nvim' },
  config = function()
    require('easy-dotnet').setup {
      lsp = {
        enabled = false,
      },
      debugger = {
        console = 'internalConsole',
        apply_value_converters = false,
        mem_cpu_usage = false,
      },
    }
  end,
}
