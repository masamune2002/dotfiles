vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text", "tex", "plaintex", "norg" },
  callback = function()
    local keymap = vim.keymap.set
    local opts = { buffer = true }

    keymap("i", "<tab>", "<cmd>AutolistTab<cr>", opts)
    keymap("i", "<s-tab>", "<cmd>AutolistShiftTab<cr>", opts)
    keymap("i", "<CR>", "<CR><cmd>AutolistNewBullet<cr>", opts)
    keymap("n", "o", "o<cmd>AutolistNewBullet<cr>", opts)
    keymap("n", "O", "O<cmd>AutolistNewBulletBefore<cr>", opts)
    keymap("n", "<CR>", "<cmd>AutolistToggleCheckbox<cr>", opts)
    keymap("n", "<C-r>", "<cmd>AutolistRecalculate<cr>", opts)

    keymap("n", ">>", ">><cmd>AutolistRecalculate<cr>", opts)
    keymap("n", "<<", "<<<cmd>AutolistRecalculate<cr>", opts)
    keymap("n", "dd", "dd<cmd>AutolistRecalculate<cr>", opts)
    keymap("v", "d", "d<cmd>AutolistRecalculate<cr>", opts)
  end,
})
