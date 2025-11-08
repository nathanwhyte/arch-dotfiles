-- Pop-up for recent buffers
-- https://github.com/leath-dub/snipe.nvim

return {
  "leath-dub/snipe.nvim",
  keys = {
    {
      "gb",
      function()
        require("snipe").open_buffer_menu()
      end,
      desc = "Open Snipe buffer menu",
    },
  },
  opts = {
    hints = {
      ---@type string
      dictionary = "asdfghiop",
    },
  },
}
