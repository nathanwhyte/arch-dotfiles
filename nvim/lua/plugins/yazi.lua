-- Yazi integration for nvim
-- https://github.com/mikavilpas/yazi.nvim

return {
  'mikavilpas/yazi.nvim',
  event = 'VeryLazy',
  dependencies = {
    -- collection of quality-of-life plugins
    -- https://github.com/folke/snacks.nvim
    'folke/snacks.nvim',
  },

  keys = {
    {
      '<leader>o-',
      mode = { 'n', 'v' },
      '<cmd>Yazi<cr>',
      desc = 'Open yazi at the current file',
    },
  },

  opts = {
    open_for_directories = false,
    keymaps = {
      show_help = '<f1>',
    },
  },

  init = function()
    vim.g.loaded_netrwPlugin = 1
  end,
}
