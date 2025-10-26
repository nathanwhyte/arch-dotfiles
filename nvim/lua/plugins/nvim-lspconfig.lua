-- LSP configuration tooling for nvim
-- https://github.com/neovim/nvim-lspconfig

return {
  "neovim/nvim-lspconfig",
  dependencies = {
    -- Useful status updates for LSP.
    -- https://github.com/j-hui/fidget.nvim
    { "j-hui/fidget.nvim", opts = {} },

    -- Automatically install LSPs and related tools to stdpath for Neovim
    -- https://github.com/williamboman/mason.nvim
    { "mason-org/mason.nvim", opts = {} },

    -- Some nice-looking LSP tools
    -- https://github.com/ray-x/navigator.lua
    {
      "ray-x/navigator.lua",
      dependencies = {
        -- GUI library for nvim
        -- https://github.com/ray-x/guihua.lua
        { "ray-x/guihua.lua", build = "cd lua/fzy && make" },

        -- LSP configuration tooling for nvim
        -- https://github.com/neovim/nvim-lspconfig
        { "neovim/nvim-lspconfig" },
      },
    },

    -- extensions for Mason
    -- https://github.com/mason-org/mason-lspconfig.nvim
    -- https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim
    "mason-org/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",

    -- Allows extra capabilities provided by blink.cmp
    -- https://github.com/saghen/blink.cmp
    "saghen/blink.cmp",
  },

  config = function()
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
      callback = function(event)
        local map = function(keys, func, desc, mode)
          mode = mode or "n"
          vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
        end

        map("<leader>cr", require("navigator.rename").rename, "Rename variable at point")
        map("<leader>ci", require("navigator.implementation").implementation, "Show implementations")

        map("<leader>cpd", require("navigator.definition").definition_preview, "Definition preview")
        map("<leader>cpt", require("navigator.definition").type_definition_preview, "Type preview")

        vim.lsp.handlers["textDocument/definition"] = require("navigator.reference").reference_handler
        map("<leader>cD", require("telescope.builtin").lsp_references, "Go to or show references")
        map("<leader>cd", require("telescope.builtin").lsp_definitions, "Go to definition")

        map("<leader>ct", require("telescope.builtin").lsp_type_definitions, "Go to type definition")
        map("<leader>cT", require("telescope.builtin").lsp_type_definitions, "Go to type definition")

        -- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
        ---@param client vim.lsp.Client
        ---@param method vim.lsp.protocol.Method
        ---@param bufnr? integer some lsp support methods only in specific files
        ---@return boolean
        local function client_supports_method(client, method, bufnr)
          if vim.fn.has("nvim-0.11") == 1 then
            return client:supports_method(method, bufnr)
          else
            ---@diagnostic disable-next-line: param-type-mismatch
            return client.supports_method(method, { bufnr = bufnr })
          end
        end

        local client = vim.lsp.get_client_by_id(event.data.client_id)

        if
          client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf)
        then
          local highlight_augroup = vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })
          vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
            buffer = event.buf,
            group = highlight_augroup,
            callback = vim.lsp.buf.document_highlight,
          })

          vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
            buffer = event.buf,
            group = highlight_augroup,
            callback = vim.lsp.buf.clear_references,
          })

          vim.api.nvim_create_autocmd("LspDetach", {
            group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
            callback = function(event2)
              vim.lsp.buf.clear_references()
              vim.api.nvim_clear_autocmds({ group = "kickstart-lsp-highlight", buffer = event2.buf })
            end,
          })
        end

        -- hover menu
        if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_hover, event.buf) then
          map("K", function()
            vim.lsp.buf.hover({
              border = "rounded",
            })
          end, "Show hover info")
        end

        -- toggle inlay hints
        if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
          map("<leader>th", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
          end, "Toggle inlay hints")
        end
      end,
    })

    local diagnostic_config = {
      severity_sort = true,
      float = { border = "rounded", source = "if_many" },
      underline = true,
      signs = vim.g.have_nerd_font and {
        text = {
          [vim.diagnostic.severity.ERROR] = "󰅚",
          [vim.diagnostic.severity.WARN] = "󰀪",
          [vim.diagnostic.severity.INFO] = "󰋽",
          [vim.diagnostic.severity.HINT] = "󰌶",
        },
      } or {},
      virtual_text = {
        source = "if_many",
        spacing = 2,
        format = function(diagnostic)
          local diagnostic_message = {
            [vim.diagnostic.severity.ERROR] = diagnostic.message,
            [vim.diagnostic.severity.WARN] = diagnostic.message,
            [vim.diagnostic.severity.INFO] = diagnostic.message,
            [vim.diagnostic.severity.HINT] = diagnostic.message,
          }
          return diagnostic_message[diagnostic.severity]
        end,
      },
    }

    vim.diagnostic.config(diagnostic_config)

    vim.keymap.set("n", "<leader>tf", function()
      local virtual_text = {
        source = "if_many",
        spacing = 2,
        format = function(diagnostic)
          local diagnostic_message = {
            [vim.diagnostic.severity.ERROR] = diagnostic.message,
            [vim.diagnostic.severity.WARN] = diagnostic.message,
            [vim.diagnostic.severity.INFO] = diagnostic.message,
            [vim.diagnostic.severity.HINT] = diagnostic.message,
          }
          return diagnostic_message[diagnostic.severity]
        end,
      }

      if not vim.diagnostic.config().virtual_text then
        diagnostic_config.virtual_text = virtual_text
      else
        diagnostic_config.virtual_text = false
      end

      vim.diagnostic.config(diagnostic_config)
    end, { desc = "LSP: Toggle virtual text (inline diagnostics)" })

    local capabilities = require("blink.cmp").get_lsp_capabilities()

    -- Enable the following language servers
    --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
    --
    --  Add any additional override configuration in the following tables. Available keys are:
    --  - cmd (table): Override the default command used to start the server
    --  - filetypes (table): Override the default list of associated filetypes for the server
    --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
    --  - settings (table): Override the default settings passed when initializing the server.
    --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
    local servers = {
      -- copilot
      -- copilot = {},

      -- cpp
      clangd = {},

      -- docker
      dockerls = {},

      -- elixir
      expert = {},

      -- go
      gopls = {},

      -- json
      jsonls = {},

      -- lua
      lua_ls = {},

      -- markup
      superhtml = {},
      emmet_ls = {},

      -- python
      basedpyright = {},
      ruff = {},

      -- rust
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = {
              enable = false,
            },
            diagnostics = {
              enable = false,
            },
          },
        },
      },
      bacon_ls = {},

      -- ruby
      ruby_lsp = {},

      -- shell
      bashls = {},

      -- text
      marksman = {},

      -- terraform
      terraformls = {},

      -- web
      astro = {},
      ts_ls = {},
      tailwindcss = {},

      -- yaml
      yamlls = {},
    }

    -- Ensure the servers and tools above are installed
    --
    -- To check the current status of installed tools and/or manually install
    -- other tools, you can run
    --    :Mason
    local ensure_installed = vim.tbl_keys(servers or {})
    vim.list_extend(ensure_installed, {
      "bacon",
      "goimports",
      "jq",
      "prettier",
      "prettierd",
      "rubocop",
      "rufo",
      "shellharden",
      "shellcheck",
      "stylelint",
      "stylua",
      "terraform",
      "uv",
      "yq",
    })

    require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

    require("mason-lspconfig").setup({
      ensure_installed = {},
      handlers = {
        function(server_name)
          local server = servers[server_name] or {}
          -- This handles overriding only values explicitly passed
          -- by the server configuration above. Useful when disabling
          -- certain features of an LSP (for example, turning off formatting for ts_ls)
          server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})
          require("lspconfig")[server_name].setup(server)
        end,
      },
    })
  end,
}
