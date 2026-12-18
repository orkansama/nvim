return {
  'axkirillov/hbac.nvim',
  config = function()
    require('hbac').setup {
      autoclose = true,
      autopin = true,
      autopin_events = { 'InsertEnter' },
      threshold = 10,
      count_pinned = true,
      close_command = function(bufnr)
        local buffer_is_terminal = vim.bo[bufnr].buftype == 'terminal'
        local buffer_is_dotnet_test = vim.api.nvim_buf_get_name(bufnr):find('dotnet test', 1, true)

        if not buffer_is_terminal or buffer_is_dotnet_test then
          vim.api.nvim_buf_delete(bufnr, { force = true })
        end
      end,
      close_buffers_with_windows = false,
    }
  end,
}
