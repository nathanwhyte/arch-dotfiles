-- Edit files using a normal Neovim buffer
-- https://github.com/stevearc/oil.nvim

return {
  "stevearc/oil.nvim",

  lazy = false,
  dependencies = {
    -- Icons for Neovim
    -- https://github.com/nvim-mini/mini.icons
    { "nvim-mini/mini.icons", opts = {} },
  },

  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {},

  init = function()
    vim.keymap.set("n", "<leader>fn", "<CMD>Oil<CR>", { desc = "Edit current directory using Oil" })
  end,
}
