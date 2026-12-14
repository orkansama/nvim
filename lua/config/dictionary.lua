vim.keymap.set('n', '<leader>zz', function()
  vim.o.spell = not vim.o.spell
end, { desc = 'Toggle Dictionary' })

vim.keymap.set('n', '<leader>z1', function()
  if vim.o.spell then
    vim.opt.spelllang = { 'en_us' }
  end
end, { desc = 'Change Dictionary to english' })

vim.keymap.set('n', '<leader>z2', function()
  if vim.o.spell then
    vim.opt.spelllang = { 'de_de' }
  end
end, { desc = 'Change Dictionary to german' })

vim.keymap.set('n', '+z', ']s', { desc = 'Next spelling error' })
vim.keymap.set('n', 'üz', '[s', { desc = 'Prev spelling error' })
