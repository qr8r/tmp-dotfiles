return {
  "stevearc/conform.nvim",

  event = { "BufReadPre", "BufNewFile" },

  config = function()
    require("conform").setup({
      formatters_by_ft = {
        ruby = { "rubocop" },
        eruby = { "htmlbeautifier" }, 
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
        yaml = { "prettier" }, 
        lua = { "stylua" },
        rust = { "rustfmt" },
        markdown = { "prettier" },
      },

      notify_on_error = true,
    })

    vim.keymap.set({ "n", "v" }, "<leader>f", function()
      require("conform").format({ 
				async = true, 
				lsp_fallback = true 
			})
    end, { desc = "[F]ormat buffer or selection" })
  end,
}
