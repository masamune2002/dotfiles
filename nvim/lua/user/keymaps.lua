local opts = { noremap = true, silent = true }

-- Shorten function name
--local keymap = vim.api.nvim_set_keymap
local keymap = vim.keymap.set
--Remap space as leader key
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local function grep_visual()
  -- Yank the selection into the unnamed register
  vim.cmd('noautocmd normal! "vy')
  local text = vim.fn.getreg('v')
  require('telescope.builtin').grep_string({ search = text })
end


-- Vim remaps
keymap('n', '<Esc>', ':noh<CR>', opts) -- Esc should clear search results
keymap('t', '<Esc>', '<C-\\><C-n>', opts) -- Esc should clear search results
keymap({ 'n', 'v' }, '<leader>y', '"+y', opts) -- Yank to system clipboard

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
keymap('v', '<leader>fg', function()
  local text = vim.fn.getreg('"')
  vim.cmd('noautocmd normal! "vy')
  local selection = vim.fn.getreg('v')
  vim.fn.setreg('"', text)
  require('telescope.builtin').live_grep({ default_text = selection })
end, opts)
keymap('n', '<leader>fh', '<cmd>Telescope oldfiles<CR>', opts)
keymap('n', '<leader>fb', '<cmd>Telescope buffers<CR>', opts)
--keymap({'n', 'v'}, '<leader>fv', require('telescope.builtin').grep_string({ default_text = text }), opts)


--keymap('n', '<leader>fs', '<cmd>Telescope live_grep default_text=<c-r>0<CR>', opts)

-- Git Fugitive (g)
keymap("n", "<leader>gs", ":Git<CR>", opts)
keymap("n", "<leader>gc", ":Git commit<CR>", opts)
keymap("n", "<leader>gp", ":Git pull<CR>", opts)
keymap("n", "<leader>gb", ":Git blame<CR>", opts)
keymap("n", "<leader>gd", ":Git diff<CR>", opts)
keymap("n", "<leader>gl", ":Git log<CR>", opts)
keymap("n", "<leader>gv", ":Gvdiffsplit<CR>", opts)
keymap("n", "<leader>gh", ":Git -c push.default=current push<CR>", opts)
keymap("n", "<leader>gD", "<cmd>DiffviewOpen<CR>", opts)           -- Diffview: open diff against index
keymap("n", "<leader>gf", "<cmd>DiffviewFileHistory %<CR>", opts)  -- Diffview: current file history
keymap("n", "<leader>gL", "<cmd>DiffviewFileHistory<CR>", opts)    -- Diffview: full repo history
keymap("n", "<leader>gq", "<cmd>DiffviewClose<CR>", opts)          -- Diffview: close

-- Select line content
keymap("n", "vv", "^vg_", opts)

-- Move selected lines up/down
keymap("v", "J", function()
  local count = vim.v.count1
  vim.cmd("normal! \27")
  local last_line = vim.fn.line("$")
  local sel_end = vim.fn.line("'>")
  count = math.min(count, last_line - sel_end)
  if count > 0 then
    vim.cmd("'<,'>m '>+" .. count)
    vim.cmd("normal! gv")
  else
    vim.cmd("normal! gv")
  end
end, opts)
keymap("v", "K", function()
  local count = vim.v.count1
  vim.cmd("normal! \27")
  local sel_start = vim.fn.line("'<")
  count = math.min(count, sel_start - 1)
  if count > 0 then
    vim.cmd("'<,'>m '<-" .. (count + 1))
    vim.cmd("normal! gv")
  else
    vim.cmd("normal! gv")
  end
end, opts)

-- Better window navigation (hjkl)
keymap("n", "<leader>h", "<C-w>h", opts)
keymap("n", "<leader>j", "<C-w>j", opts)
keymap("n", "<leader>k", "<C-w>k", opts)
keymap("n", "<leader>l", "<C-w>l", opts)

-- Append (a)
keymap("n", "<leader>ali", "i- [ ] <ESC>", opts)

-- Insert (i)
keymap("n", "<leader>ili", "i- [ ] ", opts)

-- Notes/Reminders (r)
keymap('n', '<leader>ro', '<cmd>:ObsidianNew<CR>', opts)
keymap('n', '<leader>rw', function() require("user.plugins.workflows").pick() end, { desc = "Run workflow on note" })
keymap('n', '<leader>rf', function()
  local line = vim.api.nvim_get_current_line()
  if line:find("%[%[.-%]%]") then
    vim.cmd("ObsidianFollowLink")
  else
    vim.cmd("normal! gf")
  end
end, opts)

keymap('n', '<leader>n', ':NERDTreeToggle<CR>', opts) -- Undotree toggle

keymap('n', '<leader>n', function()
  local nerdtree_open = false
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    local ft = vim.api.nvim_get_option_value('filetype', { buf = buf })
    if ft == 'nerdtree' then
      nerdtree_open = true
      break
    end
  end

  if nerdtree_open then
    vim.cmd('NERDTreeClose')
  else
    vim.cmd('NERDTreeFind')
  end
end, { silent = true })

-- Open (o)
keymap('n', '<leader>oc', '<cmd>:sp ~/.config/nvim/cheat-sheet.md<CR>', opts)
keymap('n', '<leader>os', '<cmd>:Startify<CR>', opts)
keymap('n', '<leader>ok', '<cmd>:sp ~/.config/nvim/user/keymaps.lua<CR>', opts)
keymap('n', '<leader>ov', '<cmd>:sp ~/.config/nvim/<CR>', opts)

-- Paste (p)
keymap({ 'n', 'v' }, '<leader>p', '"+p', opts) -- Paste from system clipboard
keymap({ 'n', 'v' }, '<leader>P', '0o<ESC>p', opts) -- Paste at beginning of line

-- Undotree (u)
keymap('n', '<leader>u', ':UndotreeToggle<CR> ', opts)

-- ToggleTerm (y)
keymap('n', '<leader>y', ':ToggleTerm<CR>', opts) -- Toggle terminal

-- Execute (x)
keymap("n", "<leader>xy", '"+y', opts)
keymap("n", "<leader>xyy", '"+yy', opts)
keymap("n", "<leader>xp", '"+p', opts)

