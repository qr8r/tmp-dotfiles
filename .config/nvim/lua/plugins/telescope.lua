return {
  'nvim-telescope/telescope.nvim',

  lazy = true,

  dependencies = {
    'nvim-lua/plenary.nvim',
  },

  keys = {
    { '<leader>/f', '<cmd>Telescope find_files<cr>', desc = 'Search[/] [F]iles' },
    { '<leader>/g', '<cmd>Telescope live_grep<cr>', desc = 'Search[/] [G]rep' },
    { '<leader>/b', '<cmd>Telescope buffers<cr>', desc = 'Search[/] [B]uffers' },
    { '<leader>/h', '<cmd>Telescope help_tags<cr>', desc = 'Search[/] [H]elp tags' },
    { '<leader>/k', '<cmd>Telescope keymaps<cr>', desc = 'Search[/] [K]eymaps' },
    { '<leader>/d', '<cmd>Telescope diagnostics<cr>', desc = 'Search[/] [D]iagnostics' },
    { '<leader>/gc', '<cmd>Telescope git_commits<cr>', desc = 'Search[/] [G]it [C]ommits' },
    { '<leader>/gb', '<cmd>Telescope git_branches<cr>', desc = 'Search[/] [G]it [B]ranch' },
    { '<leader>/<leader>', '<cmd>Telescope commands<cr>', desc = 'Search[/] Commands[<leader>]' },
  },

  config = function()
    require('telescope').setup({})
  end,
}
