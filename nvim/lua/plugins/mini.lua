-- A collection of small plugins that do a lot
-- https://github.com/echasnovski/mini.nvim

return {
  'nvim-mini/mini.nvim',
  config = function()
    -- better Around/Inside textobjects
    require('mini.ai').setup { n_lines = 500 }

    -- interactively align text
    require('mini.align').setup()

    -- better jumping between code blocks
    require('mini.bracketed').setup()

    -- better commenting
    require('mini.comment').setup()

    -- icon library
    require('mini.icons').setup()

    -- other smaller improvements
    require('mini.misc').setup()

    -- better window management
    require('mini.operators').setup()

    -- automatically pair opening and closing punctuation
    require('mini.pairs').setup()

    -- session management
    require('mini.sessions').setup()

    -- add/delete/replace surroundings (brackets, quotes, etc.)
    require('mini.surround').setup()

    -- remove trailing whitespace
    require('mini.trailspace').setup()
  end,
}
