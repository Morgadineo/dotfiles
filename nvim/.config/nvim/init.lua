vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
opt.wrap = false
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 300
opt.scrolloff = 8

opt.foldcolumn = "1"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true

opt.paste = false
opt.clipboard = "unnamedplus"

-- Remove sublinhados indesejados e linhas brancas em janelas flutuantes/menus
vim.cmd([[
  hi NormalUnderline gui=none cterm=none
  hi WhichKeyFloat gui=none cterm=none
  hi WhichKeyBorder gui=none cterm=none
]])

-- ============================================================================
-- LAZY BOOTSTRAP
-- ============================================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- ============================================================================
-- PLUGINS
-- ============================================================================
require("lazy").setup({
	{ "flazz/vim-colorschemes", lazy = false },
	{ "nvim-tree/nvim-web-devicons", lazy = true },
	{ "MunifTanjim/nui.nvim", lazy = true },
	{ "nvim-neotest/nvim-nio", lazy = true },
	{ "nvim-lua/plenary.nvim", lazy = true },
	{ "rktjmp/lush.nvim", lazy = true },

	{
		"folke/tokyonight.nvim",
		lazy = false, -- carrega o tema na inicialização
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("tokyonight")
		end,
	},
	{ "xiyaowong/transparent.nvim", config = true },

	{ "stevearc/dressing.nvim", event = "VeryLazy", opts = {} },
	{
		"rcarriga/nvim-notify",
		opts = { timeout = 3000, background_colour = "#000000" },
		config = function(_, opts)
			require("notify").setup(opts)
			vim.notify = require("notify")
		end,
	},
	{ "nvim-lualine/lualine.nvim", event = "VeryLazy", opts = { options = { theme = "auto", globalstatus = true } } },
	{
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		opts = { options = { diagnostics = "nvim_lsp", always_show_bufferline = true } },
	},
	{ "lukas-reineke/indent-blankline.nvim", main = "ibl", event = { "BufReadPost", "BufNewFile" }, opts = {} },

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "classic",
			icons = {
				breadcrumb = "",
				group = "",
			},
			spec = {
				{ "<leader>s", group = "Snacks" },
				{ "<leader>h", group = "Harpoon" },
				{ "<leader>b", group = "Buffers" },
				{ "<leader>c", group = "Code / LSP" },
				{ "<leader>d", group = "Debug (DAP)" },
				{ "<leader>g", group = "Git / Lazygit" },
				{ "<leader>t", group = "Terminal / Todo" },
				{ "<leader>z", group = "Telekasten Notes" },
			},
		},
	},

	{
		"ggandor/leap.nvim",
		config = function()
			local leap = require("leap")
			vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap-forward)", { desc = "Leap Forward (Leap)" })
			vim.keymap.set({ "n", "x", "o" }, "S", "<Plug>(leap-backward)", { desc = "Leap Backward (Leap)" })
			vim.keymap.set({ "n", "x", "o" }, "gs", "<Plug>(leap-from-window)", { desc = "Leap From Window (Leap)" })
		end,
	},

	{ "ggandor/flit.nvim", dependencies = { "ggandor/leap.nvim" }, opts = { labeled_modes = "nx" } },
	{
		"mrjones2014/smart-splits.nvim",
		lazy = false,
		config = function()
			local ss = require("smart-splits")
			vim.keymap.set("n", "<C-h>", ss.move_cursor_left, { desc = "Navigate Left Window (Smart-Splits)" })
			vim.keymap.set("n", "<C-j>", ss.move_cursor_down, { desc = "Navigate Down Window (Smart-Splits)" })
			vim.keymap.set("n", "<C-k>", ss.move_cursor_up, { desc = "Navigate Up Window (Smart-Splits)" })
			vim.keymap.set("n", "<C-l>", ss.move_cursor_right, { desc = "Navigate Right Window (Smart-Splits)" })
		end,
	},
	{ "chrisgrieser/nvim-origami", event = "BufReadPost", opts = {} },

	-- Auto Close Delimiters (), [], {}, "", ''
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			local npairs = require("nvim-autopairs")
			npairs.setup({
				check_ts = true,
				ts_config = {
					lua = { "string" },
					javascript = { "template_string" },
					java = false,
				},
			})
		end,
	},

	-- Harpoon v2 (<leader>h...)
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		config = function()
			local harpoon = require("harpoon")
			harpoon:setup()

			vim.keymap.set("n", "<leader>ha", function()
				harpoon:list():add()
			end, { desc = "Add File to Harpoon (Harpoon)" })
			vim.keymap.set("n", "<leader>hh", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end, { desc = "Toggle Harpoon Menu (Harpoon)" })
			vim.keymap.set("n", "<leader>hp", function()
				harpoon:list():prev()
			end, { desc = "Previous File (Harpoon)" })
			vim.keymap.set("n", "<leader>hn", function()
				harpoon:list():next()
			end, { desc = "Next File (Harpoon)" })
		end,
	},

	-- Snacks.nvim (<leader>s...)
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			bigfile = { enabled = true },
			dashboard = { enabled = true },
			notifier = { enabled = true },
			quickfile = { enabled = true },
			statuscolumn = { enabled = true },
			words = { enabled = true },
			terminal = { enabled = true },
			gitbrowse = { enabled = true },
		},
		keys = {
			{
				"<leader>sb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Find Buffers (Snacks)",
			},
			{
				"<leader>sf",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files (Snacks)",
			},
			{
				"<leader>sg",
				function()
					Snacks.picker.grep()
				end,
				desc = "Grep Text (Snacks)",
			},
			{
				"<leader>sh",
				function()
					Snacks.picker.help()
				end,
				desc = "Help Pages (Snacks)",
			},
			{
				"<leader>sn",
				function()
					Snacks.notifier.show_history()
				end,
				desc = "Notification History (Snacks)",
			},
			{
				"<leader>sr",
				function()
					Snacks.picker.recent()
				end,
				desc = "Recent Files (Snacks)",
			},
			{
				"<leader>st",
				function()
					Snacks.terminal.toggle()
				end,
				desc = "Toggle Terminal (Snacks)",
			},
			{
				"<leader>sB",
				function()
					Snacks.gitbrowse()
				end,
				desc = "Git Browse URL (Snacks)",
			},
			{
				"<leader>sL",
				function()
					Snacks.picker.git_log()
				end,
				desc = "Git Log (Snacks)",
			},
			{
				"<leader>sS",
				function()
					Snacks.picker.spelling()
				end,
				desc = "Spelling Suggestions (Snacks)",
			},
			{
				"<leader>st",
				function()
					Snacks.picker.colorschemes()
				end,
				desc = "Colorschemes (Snacks)",
			},
			{
				"<leader><space>",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files (Snacks)",
			},
			{
				"<leader>/",
				function()
					Snacks.picker.grep()
				end,
				desc = "Grep Project (Snacks)",
			},
			{
				"<leader>e",
				function()
					Snacks.explorer()
				end,
				desc = "Toggle File Explorer (Snacks)",
			},

			-- Buffers (<leader>b...)
			{
				"<leader>bd",
				function()
					Snacks.bufdelete()
				end,
				desc = "Delete Current Buffer (Snacks)",
			},
			{
				"<leader>bo",
				function()
					Snacks.bufdelete.other()
				end,
				desc = "Delete Other Buffers (Snacks)",
			},
			{ "<leader>bn", "<cmd>bnext<cr>", desc = "Next Buffer (Vim)" },
			{ "<leader>bp", "<cmd>bprevious<cr>", desc = "Previous Buffer (Vim)" },
			{
				"<leader>bl",
				function()
					Snacks.picker.buffers()
				end,
				desc = "List Buffers (Snacks)",
			},
		},
	},

	{
		"stevearc/oil.nvim",
		opts = { default_file_explorer = true },
		keys = { { "-", "<cmd>Oil<cr>", desc = "Open Parent Directory (Oil)" } },
	},
	{ "nvim-tree/nvim-tree.lua", opts = { disable_netrw = false, hijack_netrw = false } },

	-- Code Formatter (Apenas sob demanda via <leader>bf)
	{
		"stevearc/conform.nvim",
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>bf",
				function()
					require("conform").format({ async = true, lsp_fallback = true })
				end,
				mode = { "n", "v" },
				desc = "Format Current Buffer (Conform)",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "isort", "black" },
				c = { "clang-format" },
				cpp = { "clang-format" },
			},
			format_on_save = false,
		},
	},

	{
		"kdheepak/lazygit.nvim",
		keys = { { "<leader>gg", "<cmd>LazyGit<cr>", desc = "Open LazyGit (LazyGit)" } },
	},
	{ "akinsho/toggleterm.nvim", version = "*", opts = { size = 20, open_mapping = [[<c-\>]] } },

	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			ensure_installed = {
				"c",
				"cpp",
				"python",
				"java",
				"lua",
				"vim",
				"vimdoc",
				"query",
				"markdown",
				"markdown_inline",
			},
			highlight = { enable = true },
			indent = { enable = true },
		},
		config = function(_, opts)
			require("nvim-treesitter.configs").setup(opts)
		end,
	},

	-- LSP Configuration (<leader>c...)
	{
		"neovim/nvim-lspconfig",
		dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim", "hrsh7th/cmp-nvim-lsp" },
		config = function()
			require("mason").setup()
			local mason_lspconfig = require("mason-lspconfig")
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			local on_attach = function(_, bufnr)
				local map = function(keys, func, desc)
					vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
				end

				map("gd", vim.lsp.buf.definition, "Goto Definition (LSP)")
				map("gr", vim.lsp.buf.references, "Goto References (LSP)")
				map("gI", vim.lsp.buf.implementation, "Goto Implementation (LSP)")
				map("K", vim.lsp.buf.hover, "Hover Documentation (LSP)")
				map("<leader>cr", vim.lsp.buf.rename, "Rename Symbol (LSP)")
				map("<leader>ca", vim.lsp.buf.code_action, "Code Action (LSP)")
				map("[d", vim.diagnostic.goto_prev, "Previous Diagnostic (LSP)")
				map("]d", vim.diagnostic.goto_next, "Next Diagnostic (LSP)")
			end

			mason_lspconfig.setup({
				ensure_installed = { "pyright", "clangd", "lua_ls" },
			})

			vim.lsp.config("*", {
				capabilities = capabilities,
				on_attach = on_attach,
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = { diagnostics = { globals = { "vim" } } },
				},
			})

			vim.lsp.enable({ "pyright", "clangd", "lua_ls" })
		end,
	},

	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
			"windwp/nvim-autopairs",
		},
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")
			local cmp_autopairs = require("nvim-autopairs.completion.cmp")

			require("luasnip.loaders.from_vscode").lazy_load()

			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				mapping = cmp.mapping.preset.insert({
					["<C-n>"] = cmp.mapping.select_next_item(),
					["<C-p>"] = cmp.mapping.select_prev_item(),
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<CR>"] = cmp.mapping.confirm({ select = true }),
					["<Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						else
							fallback()
						end
					end, { "i", "s" }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "buffer" },
					{ name = "path" },
				}),
			})

			-- Conecta o nvim-autopairs com o nvim-cmp para fechar parênteses ao confirmar completude de funções
			cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
			})
		end,
	},

	{
		"mfussenegger/nvim-dap",
		dependencies = { "rcarriga/nvim-dap-ui", "mfussenegger/nvim-dap-python" },
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			dapui.setup()

			require("dap-python").setup("python")

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminate["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint (DAP)" })
			vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Continue Debugger (DAP)" })
			vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "Toggle DAP UI (DAP)" })
		end,
	},
})

-- ============================================================================
-- BASE SETTINGS & KEYMAPS
-- ============================================================================
local keymap = vim.keymap.set

for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
	keymap("n", key, "<Nop>", { noremap = true, silent = true })
	keymap("v", key, "<Nop>", { noremap = true, silent = true })
	keymap("i", key, "<Nop>", { noremap = true, silent = true })
end

keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlights" })

vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
	callback = function()
		vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
	end,
})
