return {
  'nvim-treesitter/nvim-treesitter',

  build = ':TSUpdate',
  event = { 'BufReadPost', 'BufNewFile' },

  config = function()
    require('nvim-treesitter.configs').setup({
      auto_install = true,

      ensure_installed = {
        'bash',
        'css',
        'embedded_template',
        'html',
        'javascript',
        'json',
        'lua',
        'markdown',
        'markdown_inline',
        'ruby',
        'rust',
        'scss',
        'toml',
        'tsx',
        'typescript',
        'vim',
        'yaml',
      },

      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },

      indent = {
        enable = true,
      },
    })
  end,
}
