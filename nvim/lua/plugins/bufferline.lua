-- adds a vscode-like bufferline
-- https://github.com/akinsho/bufferline.nvim

return {
  "akinsho/bufferline.nvim",
  lazy = true,
  dependencies = {
    -- icon library
    -- https://github.com/nvim-tree/nvim-web-devicons
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("bufferline").setup({
      options = {
        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(count, level)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end,
      },
    })

    vim.keymap.set("n", "gp", "<cmd>BufferLinePick<CR>", { desc = "Pick an active buffer" })
    vim.keymap.set("n", "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", { desc = "Close all other buffers" })
  end,
}
