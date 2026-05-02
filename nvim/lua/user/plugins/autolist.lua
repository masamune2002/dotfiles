local keymap = vim.api.nvim_set_keymap

require('autolist').setup()

keymap("i", "<tab>", "<cmd>AutolistTab<cr>")
keymap("i", "<s-tab>", "<cmd>AutolistShiftTab<cr>")
keymap("i", "<CR>", "<CR><cmd>AutolistNewBullet<cr>")
keymap("n", "o", "o<cmd>AutolistNewBullet<cr>")
keymap("n", "O", "O<cmd>AutolistNewBulletBefore<cr>")
keymap("n", "<CR>", "<cmd>AutolistToggleCheckbox<cr><CR>")
keymap("n", "<C-r>", "<cmd>AutolistRecalculate<cr>")

keymap("n", "<leader>cn", require("autolist").cycle_next_dr, { expr = true })
keymap("n", "<leader>cp", require("autolist").cycle_prev_dr, { expr = true })

keymap("n", ">>", ">><cmd>AutolistRecalculate<cr>")
keymap("n", "<<", "<<<cmd>AutolistRecalculate<cr>")
keymap("n", "dd", "dd<cmd>AutolistRecalculate<cr>")
keymap("v", "d", "d<cmd>AutolistRecalculate<cr>")

