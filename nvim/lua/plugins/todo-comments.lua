-- Highlight todo, notes, and more in comment blocks
-- https://github.com/folke/todo-comments.nvim

return {
  'folke/todo-comments.nvim',
  event = 'VimEnter',
  dependencies = {
    -- lua contrib for nvim
    -- https://github.com/nvim-lua/plenary.nvim
    'nvim-lua/plenary.nvim',
  },
  opts = {
    signs = true,
    keywords = {
      TODO = { icon = '󰅪 ', color = 'str' },
      IDEA = { icon = ' ', color = 'warning' },
      PERF = { icon = '󰾆 ', alt = { 'PERFORMANCE', 'OPTIMIZE' } },
      NOTE = { icon = ' ', color = 'hint', alt = { 'INFO' } },
      TEST = { icon = '󰙨 ', alt = { 'TESTING', 'PASSED', 'FAILED' } },
      FIXME = { icon = ' ', color = 'error', alt = { 'BUG' } },
      FEATURE = { icon = ' ', color = 'fn', alt = { 'FEAT' } },
      QUESTION = { icon = '? ', color = 'const', alt = { 'QUES' } },
      REFACTOR = { icon = ' ', color = 'char', alt = { 'REF', 'REVIEW' } },
    },

    -- apply styling to keyword only
    highlight = {
      multiline = false,
      keyword = 'bg',
      after = '',
    },

    colors = {
      char = { 'Character', '#FF80BF' },
      fn = { 'Function', '#8AFF80' },
      const = { 'Constant', '#9580FF' },
      str = { '#FFFF99' },
    },
  },
}
