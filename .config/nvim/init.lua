-------------------------------------------------------------------------------
--                                 Behaviour
-------------------------------------------------------------------------------
vim.opt.mouse = ''
vim.opt.smartcase = true
vim.opt.updatetime = 250
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.termguicolors = false
vim.opt.timeoutlen = 300

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

-------------------------------------------------------------------------------
--                                 Appearance
-------------------------------------------------------------------------------
vim.cmd.colorscheme("unokai")

vim.opt.cursorline = true
vim.opt.hlsearch = true
vim.opt.inccommand = 'nosplit'
vim.opt.lazyredraw = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.showmode = false
vim.opt.signcolumn = 'yes'

vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

-------------------------------------------------------------------------------
--                                Keybindings
-------------------------------------------------------------------------------
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('n', '<left>', '<NOP>')
vim.keymap.set('n', '<right>', '<NOP>')
vim.keymap.set('n', '<up>', '<NOP>')
vim.keymap.set('n', '<down>', '<NOP>')

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.keymap.set('n', '<leader>h', '<cmd>nohlsearch<CR>', { desc = 'Clear [H]ighlighting' })

-------------------------------------------------------------------------------
--                                  Plugins
-------------------------------------------------------------------------------
require('config.lazy')
require('lazy').setup('plugins')
