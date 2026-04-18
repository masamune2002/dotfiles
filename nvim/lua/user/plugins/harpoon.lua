local opts = { noremap = true, silent = true }
local keymap = vim.api.nvim_set_keymap
local harpoon = require("harpoon")

-- REQUIRED
harpoon:setup()

-- Show Harpoon menu without Telescope
keymap("n", "<leader>hm", "function() harpoon.ui:toggle_quick_menu(harpoon:list()) end", opts)
-- Toggle previous & next buffers stored within Harpoon list
keymap("n", "<leader>hp", "function() harpoon:list():prev() end", opts)
keymap("n", "<leader>hn", "function() harpoon:list():next() end", opts)

-- basic telescope configuration
local conf = require("telescope.config").values
local function toggle_telescope(harpoon_files)
    local file_paths = {}
    for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
    end

    require("telescope.pickers").new({}, {
        prompt_title = "Harpoon",
        finder = require("telescope.finders").new_table({
            results = file_paths,
        }),
        previewer = conf.file_previewer({}),
        sorter = conf.generic_sorter({}),
    }):find()
end

keymap("n", "<leader>fh", "function() toggle_telescope(harpoon:list()) end",
    { desc = "Open harpoon window" })
