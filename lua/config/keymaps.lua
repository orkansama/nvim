vim.g.mapleader = ' '

vim.keymap.set('n', '<leader>cp', '<cmd>:Cppath<CR>')

vim.keymap.set('n', '<leader>cn', '<cmd>:Cpname<CR>')

vim.keymap.set('n', '<leader>cd', '<cmd>:Cpdir<CR>')

vim.keymap.set({ 'n', 'v' }, '<leader>cl', ':CopypathWithLine<CR>')

vim.keymap.set('n', '<Esc>', '<cmd>:nohlsearch<CR>')

vim.keymap.set('t', '<Esc><Esc>', [[<C-\><C-n>]])

vim.keymap.set('n', 'n', 'nzz', { silent = true })
vim.keymap.set('n', 'N', 'Nzz', { silent = true })

vim.keymap.set({ 'v', 'n' }, '<leader>/', '/\\u<CR>', { silent = true })

vim.keymap.set('n', '<C-o>', '<C-o>zz', { silent = true })
vim.keymap.set('n', '<C-i>', '<C-i>zz', { silent = true })

vim.keymap.set('n', '*', '*zz', { silent = true })
vim.keymap.set('n', '#', '#zz', { silent = true })

vim.keymap.set('n', 'g;', 'g;zz', { silent = true })
vim.keymap.set('n', 'g,', 'g,zz', { silent = true })

vim.keymap.set('n', '<C-u>', '<C-u>zz', { noremap = true, silent = true })

-- https://www.reddit.com/r/neovim/comments/1707ppd/anybody_actually_use_ctrld_and_ctrlu_to_scroll/
-- thanks mr u/yendreij!
local function lazykeys(keys)
  keys = vim.api.nvim_replace_termcodes(keys, true, false, true)
  return function()
    local old = vim.o.lazyredraw
    vim.o.lazyredraw = true
    vim.api.nvim_feedkeys(keys, 'nx', false)
    vim.o.lazyredraw = old
  end
end
vim.keymap.set('n', '<c-d>', lazykeys '<c-d>zz', { noremap = true, silent = true })

vim.keymap.set('n', '+q', ':cnext<CR>zz', { desc = 'Next in Quickfix-List', silent = true })
vim.keymap.set('n', 'üq', ':cprev<CR>zz', { desc = 'Prev in Quickfix-List', silent = true })

local function csharp_tester()
  local listOfTests = vim.fn.systemlist 'find *.Test -name "*.cs" -not -path "*/bin/*" -not -path "*/obj/*"'
  table.insert(listOfTests, 1, 'Test All')

  local snacks = require 'snacks'
  snacks.picker.select(listOfTests, {
    prompt = 'Select Test',
  }, function(pickedTest)
    if pickedTest == nil then
      return vim.notify('No Test, aborting', 3)
    end

    local testFileName = vim.fn.fnamemodify(pickedTest, ':t:r')

    vim.cmd('botright ' .. math.floor(vim.o.lines * 0.4) .. 'new')
    if pickedTest == 'Test All' then
      vim.fn.jobstart('dotnet test', {
        term = true,

        on_stdout = function()
          vim.cmd 'startinsert'
        end,

        on_exit = function()
          vim.cmd 'stopinsert'
        end,
      })
    else
      vim.fn.jobstart('dotnet test --filter "' .. testFileName .. '"', {
        term = true,

        on_stdout = function()
          vim.cmd 'startinsert'
        end,

        on_exit = function()
          vim.cmd 'stopinsert'
        end,
      })
    end
  end)
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'cs',
  callback = function()
    vim.keymap.set('n', '<leader>t', csharp_tester, { desc = 'Run C# Test' })
  end,
})
