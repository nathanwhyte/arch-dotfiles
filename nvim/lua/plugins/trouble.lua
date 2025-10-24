-- Diagnostic and TODO item viewer
-- https://github.com/folke/trouble.nvim

return {
  'folke/trouble.nvim',
  dependencies = {
    -- highlight todo, notes, and more in comment blocks
    -- https://github.com/folke/todo-comments.nvim
    'folke/todo-comments.nvim',
  },
  cmd = 'Trouble',
  opts = {
    keys = {
      ['<space>'] = nil,
      ['<tab>'] = 'fold_toggle',
    },
  },

  keys = {
    {
      '<leader>cX',
      '<cmd>Trouble diagnostics toggle<cr>',
      desc = 'Workspace Diagnostics (Trouble)',
    },
    {
      '<leader>cx',
      '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',
      desc = 'Buffer Diagnostics (Trouble)',
    },
    {
      '<leader>ot',
      '<cmd>TodoQuickFix<cr>',
      desc = 'View TODOs in Trouble',
    },
    {
      '<leader>cl',
      '<cmd>Trouble lsp toggle focus=false win.size=60 win.position=right<cr>',
      desc = 'LSP Definitions / references / ... (Trouble)',
    },
    {
      '<leader>cS',
      '<cmd>Trouble symbols toggle focus=false win.size=60 win.type=split win.position=right<cr>',
      desc = 'Symbols (Trouble)',
    },
  },
}
