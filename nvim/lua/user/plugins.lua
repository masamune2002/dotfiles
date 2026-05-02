local fn = vim.fn

-- Automatically install packer
local install_path = fn.stdpath 'data' .. "/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
  PACKER_BOOTSTRAP = fn.system {
    'git',
    'clone',
    '--depth',
    '1',
    'https://github.com/wbthomason/packer.nvim',
    install_path,
  }
  print 'Installing packer close and reopen Neovim...'
  vim.cmd [[packadd packer.nvim]] end -- Autocommand that reloads neovim whenever you save the plugins.lua file
vim.cmd [[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins.lua source <afile> | PackerSync
  augroup end
]]

-- Use a protected call so we don't error out on first use
local status_ok, packer = pcall(require, 'packer')
if not status_ok then
  return
end

-- Have packer use a popup window
packer.init {
  display = {
    open_fn = function()
      return require('packer.util').float { border = 'rounded' }
    end,
  },
}

-- Install plugins
return packer.startup(function(use)
  use {
    'wbthomason/packer.nvim',                   -- Have packer manage itself
    'christoomey/vim-system-copy',              -- copy from vim to outside vim
    'mbbill/undotree',
    'mhartington/formatter.nvim',               -- text formatting
    'mhinz/vim-startify',                       -- start screen
    'nvim-lua/plenary.nvim',                    -- Useful lua functions used by lots of plugins
    'nvim-lua/popup.nvim',                      -- An implementation of the Popup API from vim in Neovim
    'pangloss/vim-javascript',                  -- javascript language server and utilities
    'ryanoasis/vim-devicons',
    'scrooloose/nerdtree',                      --file explorer
    'tpope/vim-commentary',                     -- commenting
    'tpope/vim-fugitive',                       -- git support
    'tpope/vim-surround',                       -- surround stuff with quotes, brackets, etc.
    'akinsho/toggleterm.nvim',                  -- Press a key to open a terminal in a new buffer
    'natecraddock/sessions.nvim',               -- Preserve sessions across VIM usage
    'epwalsh/obsidian.nvim',                    -- Integration with Obsidian for notes
    'arthurxavierx/vim-caser',                  -- Use a hotkey to change the case of a word
    'supercollider/scvim',                      -- Live coding music generatinon in VIM
    'tidalcycles/vim-tidal',                    -- Live coding in VIM
    'szymonwilczek/vim-be-better',
    'hrsh7th/nvim-cmp',
    'hrsh7th/cmp-nvim-lsp',
    'L3MON4D3/LuaSnip',
    'saadparwaiz1/cmp_luasnip',
    'rafamadriz/friendly-snippets',
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'neovim/nvim-lspconfig',
    -- Telescope
    'nvim-telescope/telescope.nvim',
    'nvim-telescope/telescope-media-files.nvim'
  }

  use {
    'nvim-treesitter/nvim-treesitter',
    run = function()
      require('nvim-treesitter.install').update({ with_sync = true })()
    end,
  }

  use({
    'MeanderingProgrammer/render-markdown.nvim',
    after = { 'nvim-treesitter' },
    requires = { 'nvim-mini/mini.nvim', opt = true },            -- if you use the mini.nvim suite
    -- requires = { 'nvim-mini/mini.icons', opt = true },        -- if you use standalone mini plugins
    -- requires = { 'nvim-tree/nvim-web-devicons', opt = true }, -- if you prefer nvim-web-devicons
    config = function()
        require('render-markdown').setup(
          {
            completions = {
              lsp = {
                enabled = true
              }
            },
            win_options = {
              conceallevel = {
                rendered = 2
              }
            },
            bullet = {
              right_pad = 1
            },
            checkbox = {
              right_pad = 5
            },
          }
        )
    end,
  })

  use({
    'gaoDean/autolist.nvim',
    ft = { 'markdown', 'text', 'tex', 'plaintex', 'norg' },
  })


  use ({
    'https://git.sr.ht/~whynothugo/lsp_lines.nvim',
    config = function()
      require('lsp_lines').setup()
    end
  })

  use {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
  }

  use {
  'lewis6991/gitsigns.nvim',
    config = function()
      require('gitsigns').setup()
    end
  }

  -- Themes
  use 'navarasu/onedark.nvim'
--use {'navarasu/onedark.nvim', config = function() vim.cmd.colorscheme("onedark") end }
--use ('bluz71/vim-moonfly-colors', { run = 'moonfly' })
--vim.cmd.colorscheme("moonfly")
--use {'bluz71/vim-moonfly-colors.nvim', config = function() vim.cmd.colorscheme("moonfly") end }
--use {'morhetz/gruvbox', config = function() vim.cmd.colorscheme("gruvbox") end }


    -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if PACKER_BOOTSTRAP then
    require('packer').sync()
  end
end)
