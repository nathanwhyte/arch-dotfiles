-- Magit for neovim
-- https://github.com/NeogitOrg/neogit

return {
  "NeogitOrg/neogit",
  lazy = false,
  dependencies = {
    -- Lua contrib for nvim
    -- https://github.com/nvim-lua/plenary.nvim
    "nvim-lua/plenary.nvim",

    -- Feature-rich diff viewer for Neovim
    -- https://github.com/sindrets/diffview.nvim
    "sindrets/diffview.nvim",

    -- Telescope
    -- https://github.com/nvim-telescope/telescope.nvim
    "nvim-telescope/telescope.nvim",
  },
  keys = {
    { "<leader>gg", "<cmd>Neogit<CR>", desc = "Open Neogit" },
  },
  opts = {
    mappings = {
      popup = {
        ["F"] = "PullPopup",
        ["p"] = "PushPopup",
        ["P"] = "PushPopup",
      },
    },
  },
}
