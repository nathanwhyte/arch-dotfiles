-- AI-driven tab completion for neovim (for free)
-- https://github.com/supermaven-inc/supermaven-nvim

return {
  "supermaven-inc/supermaven-nvim",
  enabled = false,
  config = function()
    require("supermaven-nvim").setup({
      keymaps = {
        accept_suggestion = "<Tab>",
        accept_word = "<right>",
      },
      color = {
        suggestion_color = "#7970A9",
        cterm = 239,
      },
    })
  end,
}
