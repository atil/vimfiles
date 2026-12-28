-- override the machine's language
vim.cmd.language('en_US')

-------------
-- Editing --
-------------

-- this is the best leader key
vim.g.mapleader = ' '

-- tabstop is 4 chars wide
vim.o.tabstop = 4

-- shifting (with << etc) is 4 chars wide
vim.o.shiftwidth = 4

-- spaces instead of tabs
vim.o.expandtab = true

-- smart indent
vim.o.smartindent = true

-- esc removes the search highlight
vim.keymap.set('n', '<esc>', '<cmd>noh<cr><esc>')

-- case-insensitive search
-- we need this for smartcase to work
-- https://stackoverflow.com/questions/2287440/#comment12651093_2288438
vim.o.ignorecase = true
vim.o.smartcase = true

-- don't break the line from the word
vim.o.linebreak = true

-- ctrl+backspace deletes the word
-- (remap: go through nvim's default <C-w> mapping, which makes it undoable)
vim.keymap.set('i', '<C-BS>', '<C-w>', { remap = true })

-- use system clipboard
vim.opt.clipboard:append('unnamed')

-- make wrapping actually usable by moving through the visual lines
vim.keymap.set('', 'k', 'gk')
vim.keymap.set('', 'j', 'gj')
vim.keymap.set('', '^', 'g^')
vim.keymap.set('', '$', 'g$')

-- scroll without moving the cursor
vim.keymap.set('', '<M-j>', '<C-e>j')
vim.keymap.set('', '<M-k>', '<C-y>k')

-- be more on the home row
vim.keymap.set('', '<M-h>', 'g^')
vim.keymap.set('', '<M-l>', 'g$')

-- better save shortcut
vim.keymap.set('', '<M-s>', '<cmd>wa<cr>')
vim.keymap.set('i', '<M-s>', '<esc><cmd>wa<cr>')

-- disable those pesky backup/swap files
vim.o.swapfile = false

-- don't go until the end of the screen to scroll further
vim.o.scrolloff = 3

-- retain what was copied after pasting
vim.keymap.set('x', 'p', 'pgvy')

-- disable status line
vim.o.laststatus = 1

-- get rid of the numbers on bottom-right
vim.o.ruler = false

-- replace selected text
vim.keymap.set('v', '<C-r>', '"hy:%s/<C-r>h//g<left><left>')

-- replace selected text interactive
vim.keymap.set('v', '<M-r>', '"hy:%s/<C-r>h//gc<left><left><left>')

-------------
-- Buffers --
-------------

vim.o.wildmode = 'longest:full,full' -- Dunno what this does

-- save when switching the buffers
vim.o.autowriteall = true

-- save on focus change
vim.api.nvim_create_autocmd('FocusLost', { command = 'silent! wa' })

-- edit/execute vimrc
vim.keymap.set('n', '<leader>ev', '<cmd>e $MYVIMRC<cr>')
vim.keymap.set('n', '<leader>sv', '<cmd>w<bar>so $MYVIMRC<cr>')

-- nvim: edit/execute ginit
vim.keymap.set('n', '<leader>egv', '<cmd>e ~/AppData/Local/nvim/ginit.lua<cr>')
vim.keymap.set('n', '<leader>sgv', '<cmd>w<bar>so ~/AppData/Local/nvim/ginit.lua<cr>')

-- better tab switching
vim.keymap.set('n', '<M-S-k>', '<cmd>bn<cr>')
vim.keymap.set('n', '<M-S-j>', '<cmd>bp<cr>')
vim.keymap.set({ 'v', 'i' }, '<M-S-k>', '<esc><cmd>bn<cr>')
vim.keymap.set({ 'v', 'i' }, '<M-S-j>', '<esc><cmd>bp<cr>')

------------
-- Splits --
------------

-- better hsplit position
vim.o.splitbelow = true

-- better vsplit position
vim.o.splitright = true

-- Prevent typos
vim.api.nvim_create_user_command('W', 'w', {})
vim.api.nvim_create_user_command('Wa', 'wa', {})

-------------
-- Plugins --
-------------

local Plug = vim.fn['plug#']

vim.fn['plug#begin']('~/vimfiles/plugged')
Plug('ap/vim-buftabline')
Plug('qpkorr/vim-bufkill')
Plug('arcticicestudio/nord-vim')
Plug('preservim/nerdtree')
Plug('ctrlpvim/ctrlp.vim')
vim.fn['plug#end']()

-- bufkill
vim.keymap.set('n', '<M-q>', '<cmd>BD!<cr>')

-- NERDTree
vim.keymap.set('n', '<C-;>', '<cmd>NERDTreeToggle<cr>')

vim.cmd('silent! colorscheme nord')

if vim.fn.isdirectory(vim.fn.expand('~/NoThoughtLost')) == 1 then
  vim.cmd.cd('~/NoThoughtLost')
end
vim.api.nvim_create_user_command('Md', 'set syntax=markdown', {})

-- add a `ginit.vim` and have `runtime ginit.lua`
-- nvim-qt doesn't look for a `ginit.lua`

---------------
-- ginit.lua --
---------------
-- local map = vim.keymap.set
-- local fontsize = 13
--
-- local function adjust_font_size(amount)
--   fontsize = fontsize + amount
--   vim.cmd('GuiFont! Consolas:h' .. fontsize)
-- end
--
-- local function toggle_full_screen()
--   vim.fn.GuiWindowFullScreen(vim.g.GuiWindowFullScreen == 1 and 0 or 1)
-- end
--
-- vim.keymap.set('', '<C-=>', function() adjust_font_size(1) end)
-- vim.keymap.set('', '<C-->', function() adjust_font_size(-1) end)
-- vim.keymap.set('', '<F11>', toggle_full_screen)
--
-- vim.cmd('GuiTabline 0')
-- adjust_font_size(0)
