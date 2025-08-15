return {
	{
		"mason-org/mason.nvim",

		version = "1.11.0",
		build = ":MasonUpdate",

		config = function()
			require("mason").setup()
		end,
	},

	{
		"mason-org/mason-lspconfig.nvim",

		version = "1.32.0",
		dependencies = {
			{ "neovim/nvim-lspconfig" },
			{ "hrsh7th/cmp-nvim-lsp" },
			{ "mason-org/mason.nvim" },
		},

		config = function()
			local lspconfig = require("lspconfig")
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local wanted = {
				"ruby_ls",
				"tsserver",
				"eslint",
				"html",
				"cssls",
				"jsonls",
				"lua_ls",
				"rust_analyzer",
				"yamlls",
				"tailwindcss",
			}

			require("mason-lspconfig").setup({
				automatic_installation = true,
				ensure_installed = wanted,
			})

			-- Breaking change introduced in v2.0.0 here
			-- incompatible until can upgrade nvim (nix channel)
			-- to 0.11.0
			require("mason-lspconfig").setup_handlers({
				function(server_name)
					if vim.tbl_contains(wanted, server_name) then
						lspconfig[server_name].setup({
							capabilities = capabilities,
						})
					end
				end,

				["lua_ls"] = function()
					lspconfig.lua_ls.setup({
						capabilities = capabilities,
						settings = {
							Lua = {
								diagnostics = {
									globals = { "vim" },
								},
							},
						},
					})
				end,
			})
		end,
	},
}
