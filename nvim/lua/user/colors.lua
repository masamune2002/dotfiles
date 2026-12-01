require('onedark').setup {
  style = 'deep'
}

require('onedark').load()

vim.o.termguicolors = true

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "SpellBad", { underline = true, fg = "#e06c75" })
  end,
})
-- Trigger it now since the colorscheme already loaded
vim.api.nvim_set_hl(0, "SpellBad", { underline = true, fg = "#e06c75" })

