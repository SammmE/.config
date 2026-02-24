vim.g.mapleader = " "

-- Shorten function name
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ==========================================
-- BASIC KEYBINDS
-- ==========================================

-- Arrow keys off to force hjkl (Hard Mode)
map({ "n", "v", "i" }, "<Up>", "<Nop>", opts)
map({ "n", "v", "i" }, "<Down>", "<Nop>", opts)
map({ "n", "v", "i" }, "<Left>", "<Nop>", opts)
map({ "n", "v", "i" }, "<Right>", "<Nop>", opts)

-- Quality of life (Save, Quit, Clear Highlights)
map("n", "<leader>w", "<cmd>write<cr>", opts)
map("n", "<leader>q", "<cmd>quit<cr>", opts)
map("n", "<leader>h", "<cmd>nohlsearch<cr>", opts)

-- ==========================================
-- WINDOW & BUFFER NAVIGATION
-- ==========================================

-- Window Navigation (Move between splits with Ctrl+hjkl)
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- Window Resizing (Resize with Ctrl+Arrows)
map("n", "<C-Up>", ":resize -2<CR>", opts)
map("n", "<C-Down>", ":resize +2<CR>", opts)
map("n", "<C-Left>", ":vertical resize -2<CR>", opts)
map("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Buffer Switching (Fastest way to toggle previous buffer)
map("n", "<leader><leader>", "<C-^>", opts)

-- Buffer Cycling (Optional: use ]b and [b)
map("n", "]b", ":bnext<CR>", opts)
map("n", "[b", ":bprev<CR>", opts)

-- Telescope Buffers (Search open files)
-- Note: This requires Telescope to be installed
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", opts)

-- ==========================================
-- VISUAL MODE TWEAKS
-- ==========================================

-- Indenting (Stay in visual mode after indenting)
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- Move Text Up/Down (Visual Block Mode - like VS Code Alt+Up/Down)
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Paste without losing register (Keep copied text after pasting)
map("x", "<leader>p", "\"_dP", opts)

-- ==========================================
-- INSERT MODE SHORTCUTS
-- ==========================================

-- Emacs-style navigation in Insert mode
map("i", "<M-h>", "<Left>", opts)
map("i", "<M-j>", "<Down>", opts)
map("i", "<M-k>", "<Up>", opts)
map("i", "<M-l>", "<Right>", opts)
map("i", "<M-b>", "<C-o>b", opts)  -- Move back a word
map("i", "<M-w>", "<C-o>w", opts)  -- Move forward a word
map("i", "<M-d>", "<C-o>dw", opts) -- Delete next word
