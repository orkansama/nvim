require('vim._core.ui2').enable {
  enable = true,
  msg = {
    targets = 'cmd',
    dialog = {
      height = 0.5,
    },
    msg = {
      height = 0.5,
    },
    pager = {
      height = 0.999,
    },
  },
}

vim.opt.tabstop = 4

vim.opt.shiftwidth = 4

vim.opt.smartindent = true

vim.opt.expandtab = true

vim.opt.signcolumn = 'yes'

vim.opt.relativenumber = true

vim.opt.number = true

vim.opt.showmode = false

vim.opt.clipboard = 'unnamedplus'

vim.opt.hlsearch = true

vim.opt.smartcase = true

vim.opt.ignorecase = true

vim.opt.wrap = false

vim.opt.undofile = true

vim.opt.showtabline = 2

vim.opt.swapfile = false

vim.opt.autoread = true

vim.opt.updatetime = 300

vim.loader.enable()

vim.opt.winborder = 'rounded'

vim.o.spell = true
vim.opt.spelllang = { 'de_de' }

vim.opt.spellsuggest = "best,9"
