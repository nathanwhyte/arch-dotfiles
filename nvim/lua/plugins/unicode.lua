-- Unicode tools for (n)vim
-- https://github.com/chrisbra/unicode.vim

return {
  'chrisbra/unicode.vim',

  dependencies = {
    -- fzf integration for nvim
    -- https://github.com/junegunn/fzf
    'junegunn/fzf',
  },

  init = function()
    -- search for a unicode character and insert it
    -- emulate Doom Emacs' unicode menu behavior
    vim.keymap.set('n', '<leader>iu', '<cmd>call unicode#Fuzzy()<CR>')
  end,
}
