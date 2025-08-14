local map = vim.keymap.set

-- Map Ctrl+q to :q! in normal mode
map("n", "<C-e>", "<cmd>q!<CR>", { desc = "Force quit Neovim" })
map("i", "<C-e>", "<cmd>q!<CR>", { desc = "Force quit Neovim" })

map("n", "<C-t>", "<cmd>NvimTreeFocus<CR>" )

map("i", "<C-s>", "<cmd>w<CR>" )

map("n", "<C-F>", "<cmd>Telescope live_grep cwd=.<CR>")

map("v", "x", "\"*x")
map("n", "x", "\"*x")

map("v", "<S-d>", "\"*d")
map("n", "<S-d>", "\"*d")

map("n", "<A-q>", "<cmd>bn|bd#<CR>")
map("i", "<A-q>", "<cmd>bn|bd#<CR>")
map("n", "<A-q>", "<cmd>bn|bd#<CR>")
