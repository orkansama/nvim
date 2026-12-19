return {
  'theprimeagen/harpoon',
  branch = 'harpoon2',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    local harpoon = require 'harpoon'
    harpoon:setup {
      settings = {
        save_on_toggle = true,
      },
    }

    vim.keymap.set({ 'n', 'v' }, '<leader>h', function()
      harpoon.ui:toggle_quick_menu(harpoon:list(), { ui_width_ratio = 0.3 })
    end)
    vim.keymap.set({ 'n', 'v' }, '<leader>a', function()
      harpoon:list():add()
    end)

    for i = 1, 9 do
      vim.keymap.set({ 'n', 'v' }, '<leader>' .. i, function()
        harpoon:list():select(i)
      end)
    end
  end,
}
