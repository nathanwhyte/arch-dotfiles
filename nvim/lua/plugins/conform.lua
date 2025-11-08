-- Manage formatters
-- https://github.com/stevearc/conform.nvim

return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      mode = "n",
      desc = "Format buffer",
    },
  },

  opts = {
    log_level = vim.log.levels.DEBUG,

    notify_on_error = false,

    default_format_opts = {
      lsp_format = "fallback",
    },

    formatters_by_ft = {
      -- interpreted
      sh = { "shfmt", "shellcheck" },
      lua = { "stylua" },
      python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
      elixir = { "mix" },
      ruby = { "rufo", "rubocop" },
      eruby = { "erb_format" },

      -- compiled
      rust = { "rustfmt", "dioxus" },
      csharp = { "csharpier" },
      go = { "goimports", "gofmt" },

      -- markup
      markdown = { "prettier", "markdownfmt", stop_after_first = true },
      toml = { "taplo" },
      json = { "jq" },
      yaml = { "yq" },

      -- web
      html = { "prettierd", "prettier", stop_after_first = true },
      css = { "stylelint", "prettier" },
      javascript = { "prettierd", "prettier", stop_after_first = true },
      javascriptreact = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "biome", "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "biome", "prettierd", "prettier", stop_after_first = true },

      -- specific file types
      ["astro"] = { "prettierd", "prettier", stop_after_first = true },
      ["exs"] = { "mix" },
      ["heex"] = { "mix" },
      ["jsonc"] = { "jq" },
      ["tf"] = { "terraform_fmt" },

      -- catch-alls
      ["*"] = { "codespell" },
      ["_"] = { "dockerfmt", "trim_whitespace" },
    },

    -- custom formatters
    formatters = {
      shfmt = {
        command = "shfmt",
        args = { "-i", "2" },
      },
      dockerfmt = {
        command = "dockerfmt",
        args = {
          "2>/dev/null",
        },

        ---@diagnostic disable-next-line: unused-local
        condition = function(self, ctx)
          return vim.fs.basename(ctx.filename) ~= "Docker"
        end,
      },
    },
  },
}
