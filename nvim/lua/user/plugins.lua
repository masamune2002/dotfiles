 -- Bootstrap lazy.nvim
  local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
  if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
      'git', 'clone', '--filter=blob:none',
      'https://github.com/folke/lazy.nvim.git',
      '--branch=stable',
      lazypath,
    })
  end
  vim.opt.rtp:prepend(lazypath)

  require('lazy').setup({
    'christoomey/vim-system-copy',              -- copy from vim to outside vim
    'mbbill/undotree',
    'mhartington/formatter.nvim',               -- text formatting
    'mhinz/vim-startify',                       -- start screen
    'nvim-lua/plenary.nvim',                    -- Useful lua functions used by lots of plugins
    'nvim-lua/popup.nvim',                      -- An implementation of the Popup API from vim in Neovim
    'pangloss/vim-javascript',                  -- javascript language server and utilities
    'ryanoasis/vim-devicons',
    'scrooloose/nerdtree',                      -- file explorer
    'tpope/vim-commentary',                     -- commenting
    'tpope/vim-fugitive',                       -- git support
    'tpope/vim-surround',                       -- surround stuff with quotes, brackets, etc.
    'akinsho/toggleterm.nvim',                  -- Press a key to open a terminal in a new buffer
    'natecraddock/sessions.nvim',               -- Preserve sessions across VIM usage
--    'epwalsh/obsidian.nvim',                    -- Integration with Obsidian for notes
    'arthurxavierx/vim-caser',                  -- Use a hotkey to chang the case of a word
    'supercollider/scvim',                      -- Live coding music generation in VIM
    'tidalcycles/vim-tidal',                    -- Live coding in VIM
    'szymonwilczek/vim-be-better',
    'hrsh7th/nvim-cmp',
    'hrsh7th/cmp-nvim-lsp',
    'L3MON4D3/LuaSnip',
    'saadparwaiz1/cmp_luasnip',
    'rafamadriz/friendly-snippets',
    'williamboman/mason.nvim',
    'williamboman/mason-lspconfig.nvim',
    'neovim/nvim-lspconfig',                     -- Telescope
    'nvim-telescope/telescope.nvim',
    'nvim-telescope/telescope-media-files.nvim',
    "tris203/precognition.nvim",
    "chrisgrieser/nvim-spider",
    {
      'mikavilpas/yazi.nvim',
      event = 'VeryLazy',
      dependencies = { 'nvim-lua/plenary.nvim' },
      keys = {
        { '<leader>-', '<cmd>Yazi<cr>', mode = { 'n', 'v' }, desc = 'Open yazi at the current file' },
        { '<leader>cw', '<cmd>Yazi cwd<cr>', desc = 'Open yazi in working directory' },
        { '<c-up>', '<cmd>Yazi toggle<cr>', desc = 'Resume last yazi session' },
      },
      opts = {
        open_for_directories = false,
        keymaps = {
          show_help = '<f1>',
        },
      },
    },

    {
      'nvim-treesitter/nvim-treesitter',
      build = ':TSUpdate',
    },

    {
      'gaoDean/autolist.nvim',
      ft = { 'markdown', 'text', 'tex', 'plaintex', 'norg' },
      config = function()
        local autolist = require('autolist')
        autolist.setup()
        local keymap = vim.keymap.set
        keymap("n", "<leader>cn", autolist.cycle_next_dr, { expr = true, buffer = true })
        keymap("n", "<leader>cp", autolist.cycle_prev_dr, { expr = true, buffer = true })
      end,
    },

    {
      'MeanderingProgrammer/render-markdown.nvim',
      dependencies = { 'nvim-treesitter/nvim-treesitter' },
      config = function()
        require('render-markdown').setup({
          completions = {
            lsp = {
              enabled = true,
            },
          },
          win_options = {
            conceallevel = {
              rendered = 2,
            },
          },
          bullet = {
            right_pad = 1,
          },
          checkbox = {
            right_pad = 5,
          },
        })
      end,
    },

    {
      'https://git.sr.ht/~whynothugo/lsp_lines.nvim',
      config = function()
        require('lsp_lines').setup()
      end,
    },

    {
      'ThePrimeagen/harpoon',
      branch = 'harpoon2',
    },

    {
      'lewis6991/gitsigns.nvim',
      config = function()
        require('gitsigns').setup()
      end,
    },

    {
      'sindrets/diffview.nvim',
      cmd = { 'DiffviewOpen', 'DiffviewFileHistory', 'DiffviewClose' },
      opts = {},
    },

    -- Themes
    'navarasu/onedark.nvim',
    -- 'bluz71/vim-moonfly-colors.nvim',
    -- 'morhetz/gruvbox',
  })

