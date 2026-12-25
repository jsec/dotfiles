vim.g.mapleader = ','

vim.opt.laststatus = 3
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.updatetime = 300
vim.opt.termguicolors = true
vim.opt.completeopt = { 'menuone', 'noselect' }
vim.opt.scrolloff = 10
vim.opt.mouse = 'a'
vim.opt.nu = true
vim.opt.wildignore = {
    '**/node_modules',
    '**/tmp',
    '**/dist',
    '**/.git',
    '**/bin',
}

-- State directories
local cache_dir = vim.env.HOME .. '/.cache/nvim/'

vim.opt.backup = true
vim.opt.backupdir = cache_dir .. 'backup//'
vim.opt.directory = cache_dir .. 'swap//'
vim.opt.undofile = true
vim.opt.undodir = cache_dir .. 'undo/'

vim.api.nvim_set_hl(0, 'SnippetTabstop', {})
vim.api.nvim_set_hl(0, 'SnippetTabstopActive', {})

-- Temporary fix for tmux 3.7a
-- vim.opt.termsync = false
