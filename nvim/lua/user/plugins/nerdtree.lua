vim.g.NERDTreeSortHiddenFirst = true
vim.g.NERDTreeShowBookmarks = true
vim.g.NERDTreeShowFiles = true
vim.g.NERDTreeShowHidden = true
vim.g.NERDTreeAutoDeleteBuffer = true
vim.g.NERDTreeNaturalSort = true
vim.g.NERDTreeShowLineNumbers = true
vim.g.NERDTreeChDirMode = 2

local nerdtree = {}

function nerdtree.setup()
  local markers = { '.git', '.gitignore', 'package.json', 'init.lua', 'mix.exs' }
  local current = vim.fn.getcwd()
  
  for _, marker in ipairs(markers) do
    local found = vim.fn.finddir(marker, current .. ';')
    if found ~= '' then
      vim.fn.chdir(vim.fn.fnamemodify(found, ':h'))
      return
    end
  end
end

return nerdtree
