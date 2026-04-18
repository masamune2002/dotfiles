local opts = { noremap = true, silent = true }

-- Shorten function name
local keymap = vim.api.nvim_set_keymap
--Remap space as leader key
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Vim remaps
keymap('n', '<Esc>', ':noh<CR>', opts) -- Esc should clear search results
keymap('t', '<Esc>', '<C-\\><C-n>', opts) -- Esc should clear search results

-- Leader Commands
keymap('n', '<leader>src', '<cmd>:source ~/.config/nvim/init.lua<CR>', opts) -- Source init.lua
keymap("n", "<leader>z", "<C-z>", opts) -- Suspend
keymap("n", "<leader>sh", ":split | :Startify<CR>", opts) -- Open horizontal split
keymap("n", "<leader>sv", ":vsplit | :Startify<CR>", opts) -- Open vertical split

-- Claude Code (c)
vim.api.nvim_create_user_command("Claude", function()
  require("user.claude").open()
end, {})
keymap("n", "<leader>cc", "<cmd>Claude<CR>", { desc = "Open Claude REPL in terminal tab" })

-- Telescope (f)
keymap('n', '<leader>ff', '<cmd>Telescope find_files<CR>', opts)
keymap('n', '<leader>fg', '<cmd>Telescope live_grep<CR>', opts)
keymap('n', '<leader>fh', '<cmd>Telescope oldfiles<CR>', opts)
keymap('n', '<leader>fb', '<cmd>Telescope buffers<CR>', opts)
keymap('n', '<leader>fs', '<cmd>Telescope git_status<CR>', opts)

-- Git Fugitive (g)
keymap("n", "<leader>gs", ":Git<CR>", opts)
keymap("n", "<leader>gc", ":Git commit<CR>", opts)
keymap("n", "<leader>gp", ":Git pull<CR>", opts)
keymap("n", "<leader>gb", ":Git blame<CR>", opts)
keymap("n", "<leader>gd", ":Git diff<CR>", opts)
keymap("n", "<leader>gl", ":Git log<CR>", opts)
keymap("n", "<leader>gv", ":Gvdiffsplit<CR>", opts)
keymap("n", "<leader>gh", ":Git -c push.default=current push<CR>", opts)

-- Better window navigation (hjkl)
keymap("n", "<leader>h", "<C-w>h", opts)
keymap("n", "<leader>j", "<C-w>j", opts)
keymap("n", "<leader>k", "<C-w>k", opts)
keymap("n", "<leader>l", "<C-w>l", opts)

-- Append (a)
keymap("n", "<leader>ali", "i- [ ] <ESC>", opts)

-- Insert (i)
keymap("n", "<leader>ili", "i- [ ] ", opts)

-- Open (o)
keymap('n', '<leader>oc', '<cmd>:sp ~/.config/nvim/cheat-sheet.md<CR>', opts)
keymap('n', '<leader>os', '<cmd>:Startify<CR>', opts)
keymap('n', '<leader>ok', '<cmd>:sp ~/.config/nvim/user/keymaps.lua<CR>', opts)
keymap('n', '<leader>ov', '<cmd>:sp ~/.config/nvim/<CR>', opts)

-- Packer (p)
keymap('n', '<leader>pi', ':PackerInstall<CR>', opts) -- Packer Install

-- Undotree (u)
keymap('n', '<leader>u', ':UndotreeToggle<CR> ', opts) keymap('n', '<leader>n', ':NERDTreeToggle<CR>', opts) -- Undotree toggle

-- ToggleTerm (y)
keymap('n', '<leader>y', ':ToggleTerm<CR>', opts) -- Toggle terminal

-- Notes/Reminders (r)
keymap('n', '<leader>ro', '<cmd>:ObsidianNew<CR>', opts)

-- diepm/vim-rest-console (x)
keymap("n", "<leader>xr", ":call VrcQuery()<CR>", opts)

