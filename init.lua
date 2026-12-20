require 'core.options'
require 'core.autocmds'

vim.g.mapleader = ' '
K = require 'core.keymaps'

-- Install lazy.nvim
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local out = vim.fn.system {
		'git',
		'clone',
		'--filter=blob:none',
		'--branch=stable',
		'https://github.com/folke/lazy.nvim.git',
		lazypath,
	}
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
			{ out, 'WarningMsg' },
			{ '\nPress any key to exit...' },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Load plugins
require('lazy').setup {
	-- Tools
	{
		'iamcco/markdown-preview.nvim',
		build = function()
			vim.fn['mkdp#util#install']()
		end,
	},

	-- Syntax / Highlighting
	'elkowar/yuck.vim',
	{ 'Fymyte/rasi.vim', ft = 'rasi' },

	{
		'nvim-treesitter/nvim-treesitter',
		dependencies = {
			'nvim-treesitter/nvim-treesitter-textobjects',
			'neovim-treesitter/treesitter-parser-registry',
			'kiyoon/repeatable-move.nvim',
		},
		config = function()
			require 'core.configs.treesitter'
			K.load 'treesitter'
		end,
	},

	-- Writting
	{
		'kevinhwang91/nvim-ufo',
		dependencies = 'kevinhwang91/promise-async',
		config = function()
			require('ufo').setup()
		end,
	},

	{
		'chentoast/marks.nvim',
		config = function()
			require 'core.configs.marks'
		end,
	},

	'tpope/vim-commentary',
	'tpope/vim-surround',
	'lambdalisue/suda.vim',
	'mg979/vim-visual-multi',
	{
		'kevinhwang91/nvim-hlslens',
		config = function()
			require('hlslens').setup()
		end,
	},

	{
		'smoka7/hop.nvim',
		version = '*',
		config = function()
			require('hop').setup {
				keys = 'hjkl',
				uppercase_labels = true,
			}

			K.load 'hop'
		end,
	},

	{
		'windwp/nvim-autopairs',
		config = function()
			require 'core.configs.autopairs'
		end,
	},

	-- LSP / Completions
	{
		'hrsh7th/cmp-nvim-lsp',
		dependencies = {
			'L3MON4D3/LuaSnip',
			'hrsh7th/nvim-cmp',
			'folke/lazydev.nvim',
			'williamboman/mason.nvim',
			'williamboman/mason-lspconfig.nvim',
			'WhoIsSethDaniel/mason-tool-installer.nvim',
			'neovim/nvim-lspconfig',
			'stevearc/conform.nvim',
			'SmiteshP/nvim-navic',
		},
		config = function()
			require 'core.configs.mason'
			K.load 'cmp'
		end,
	},

	-- UI
	{
		'catppuccin/nvim',
		priority = 1000,
		config = function()
			require 'core.configs.theme'
		end,
	},

	{
		'lukas-reineke/indent-blankline.nvim',
		config = function()
			require 'core.configs.indent-blankline'
		end,
	},

	'tpope/vim-fugitive',
	{
		'nvim-pack/nvim-spectre',
		config = function()
			require('spectre').setup()
			K.load 'spectre'
		end,
	},

	{
		'goolord/alpha-nvim',
		dependencies = 'nvim-tree/nvim-web-devicons',
		config = function()
			require 'core.configs.alpha'
		end,
	},

	-- 'preservim/tagbar',

	{
		'akinsho/toggleterm.nvim',
		config = function()
			require 'core.configs.toggleterm'
			K.load 'toggleterm'
		end,
	},

	{
		'lewis6991/gitsigns.nvim',
		dependencies = {
			'nvim-lua/plenary.nvim',
		},
		config = function()
			require('gitsigns').setup()
			K.load 'gitsigns'
		end,
	},

	{
		'utilyre/barbecue.nvim',
		enabled = false, -- incompatible with Neovim 0.13 (BufModifiedSet removed)
		dependencies = {
			'neovim/nvim-lspconfig',
			'SmiteshP/nvim-navic',
			'nvim-tree/nvim-web-devicons',
		},
		config = function()
			require 'core.configs.barbecue'
		end,
	},

	{
		'romgrk/barbar.nvim',
		dependencies = {
			'nvim-tree/nvim-web-devicons',
			'lewis6991/gitsigns.nvim',
		},
		config = function()
			require 'core.configs.barbar'
		end,
	},

	{
		'nvim-telescope/telescope.nvim',
		tag = 'v0.2.2',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'nvim-telescope/telescope-live-grep-args.nvim',
		},
		config = function()
			require 'core.configs.telescope'
			K.load 'telescope'
		end,
	},

	{
		'folke/noice.nvim',
		config = function()
			require 'core.configs.noice'
		end,
	},

	{
		'nvim-lualine/lualine.nvim',
		dependencies = {
			'nvim-tree/nvim-web-devicons',
		},
		config = function()
			require 'core.configs.lualine'
		end,
	},

	{
		'nvim-neo-tree/neo-tree.nvim',
		branch = 'v3.x',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'nvim-tree/nvim-web-devicons',
			'MunifTanjim/nui.nvim',
		},
		config = function()
			require 'core.configs.neo-tree'
			K.load 'neotree'
		end,
	},
}
