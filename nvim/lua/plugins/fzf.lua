-- fzf 💜 (n)vim
-- https://github.com/ibhagwan/fzf-lua

return {
  "ibhagwan/fzf-lua",
  keys = {
    {
      "<leader>/",
      function()
        require("fzf-lua").lgrep_curbuf({
          winopts = {
            row = 1,
            col = 0,
            height = 0.5,
            width = 1,
            backdrop = 75,
          },
        })
      end,
      desc = "Grep (curbuf)",
    },
    {
      "<leader><space>",
      function()
        require("fzf-lua").git_files({
          winopts = {
            row = 1,
            col = 0,
            height = 0.5,
            width = 1,
            backdrop = 75,
          },
        })
      end,
      desc = "Find Files (git-files)",
    },
  },
}
