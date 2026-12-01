local keymap = vim.keymap.set

keymap({ "n", "o", "x" }, "w", "<cmd>lua require('spider').motion('w')<CR>")
keymap({ "n", "o", "x" }, "e", "<cmd>lua require('spider').motion('e')<CR>")
keymap({ "n", "o", "x" }, "b", "<cmd>lua require('spider').motion('b')<CR>")
keymap({ "n", "o", "x" }, "ge", "<cmd>lua require('spider').motion('ge')<CR>")

