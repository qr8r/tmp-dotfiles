return {
  'lewis6991/gitsigns.nvim',

  config = function()
    require('gitsigns').setup()

    -- Git
    vim.fn.sign_define("GitSignsAdd",    {
      texthl = "GitSignsAdd",
      text = "│",
    })

    vim.fn.sign_define("GitSignsChange", {
      text = "│",
      texthl = "GitSignsChange",
    })

    vim.fn.sign_define("GitSignsDelete", {
      text = "│",
      texthl = "GitSignsDelete"
    })

    -- Linter
    vim.fn.sign_define("DiagnosticSignError", {
      texthl = "DiagnosticSignError",
      text = "",
    })

    vim.fn.sign_define("DiagnosticSignWarn",  {
      texthl = "DiagnosticSignWarn",
      text = "",
    })

    vim.fn.sign_define("DiagnosticSignInfo",  {
      texthl = "DiagnosticSignInfo",
      text = "",
    })

    vim.fn.sign_define("DiagnosticSignHint",  {
      texthl = "DiagnosticSignHint",
      text = "",
    })
  end,
}
