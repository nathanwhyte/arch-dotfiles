-- collection of quality-of-life plugins
-- https://github.com/folke/snacks.nvim

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,

  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    bufdelete = { enabled = true },
    dashboard = {
      enabled = true,
      sections = {
        {
          section = "terminal",
          cmd = vim.fn.expand("fortune -s | cowsay -f $HOME/.config/cowsay/elephant.cow"),
          -- cmd = 'fortune -s | cowsay -f /Users/natew/.config/cowsay/elephant.cow',
          hl = "key",
          height = 30,
          padding = 1,
        },
        {
          pane = 2,
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
        },
      },
    },
    indent = {
      enabled = true,
      animate = {
        enabled = false,
      },
      chunk = {
        enabled = true,
        scope = {
          underline = false,
        },
        char = {
          arrow = "╼",
        },
      },
    },
    input = { enabled = true },
    notifier = {
      enabled = true,
      timeout = 2000,
    },
    quickfile = { enabled = true },
    rename = { enabled = true },
    scope = { enabled = true },
    statuscolumn = { enabled = true },
    util = { enabled = true },

    styles = {
      notification = {
        wo = { wrap = true }, -- Wrap notifications
      },
    },
  },
  keys = {
    -- git
    {
      "<leader>gb",
      function()
        Snacks.picker.git_branches()
      end,
      desc = "Search Git Branches",
    },
    {
      "<leader>gl",
      function()
        Snacks.picker.git_log()
      end,
      desc = "Search Git Log",
    },
    {
      "<leader>gL",
      function()
        Snacks.picker.git_log_line()
      end,
      desc = "Search Git Log for Current Line",
    },
    {
      "<leader>gs",
      function()
        Snacks.picker.git_status()
      end,
      desc = "Search Git Status",
    },
    {
      "<leader>gd",
      function()
        Snacks.picker.git_diff()
      end,
      desc = "Search Git Diff Hunks",
    },
    {
      "<leader>gf",
      function()
        Snacks.picker.git_log_file()
      end,
      desc = "Search Git Log for Current File",
    },
    {
      "<leader>gB",
      function()
        Snacks.gitbrowse()
      end,
      desc = "Open File on Git Remote",
      mode = { "n", "v" },
    },

    -- searches
    {
      "<leader>sc",
      function()
        Snacks.picker.command_history()
      end,
      desc = "Search Command History",
    },
    {
      "<leader>sC",
      function()
        Snacks.picker.commands()
      end,
      desc = "Search Vim & Nvim Commands",
    },
    {
      "<leader>sd",
      function()
        Snacks.picker.diagnostics()
      end,
      desc = "Search Diagnostics",
    },
    {
      "<leader>sD",
      function()
        Snacks.picker.diagnostics_buffer()
      end,
      desc = "Search Diagnostics for Current Buffer",
    },
    {
      "<leader>ssh",
      function()
        Snacks.picker.help()
      end,
      desc = "Search Help Pages",
    },
    {
      "<leader>ssH",
      function()
        Snacks.picker.highlights()
      end,
      desc = "Search Highlights",
    },
    {
      "<leader>ssi",
      function()
        Snacks.picker.icons()
      end,
      desc = "Search and Insert Icons",
    },
    {
      "<leader>ssj",
      function()
        Snacks.picker.jumps()
      end,
      desc = "Search Jumps",
    },
    {
      "<leader>ssk",
      function()
        Snacks.picker.keymaps()
      end,
      desc = "Search Configured Keymaps",
    },
    {
      "<leader>sm",
      function()
        Snacks.picker.marks()
      end,
      desc = "Search Marks",
    },
    {
      "<leader>ssM",
      function()
        Snacks.picker.man()
      end,
      desc = "Search Available Man Pages",
    },
    {
      "<leader>ssp",
      function()
        Snacks.picker.lazy()
      end,
      desc = "Search for Plugin Spec",
    },
    {
      "<leader>sq",
      function()
        Snacks.picker.qflist()
      end,
      desc = "Search in Quickfix List",
    },
    {
      "<leader>ssR",
      function()
        Snacks.picker.resume()
      end,
      desc = "Resume Last Search",
    },
    {
      "<leader>ssu",
      function()
        Snacks.picker.undo()
      end,
      desc = "Search Undo History",
    },
    {
      "<leader>uC",
      function()
        Snacks.picker.colorschemes()
      end,
      desc = "Search Available Colorschemes",
    },

    -- lsp
    {
      "<leader>cw",
      function()
        Snacks.picker.lsp_symbols()
      end,
      desc = "Search LSP Symbols for Current Buffer",
    },
    {
      "<leader>cW",
      function()
        Snacks.picker.lsp_workspace_symbols()
      end,
      desc = "Search LSP Workspace Symbols",
    },

    -- buffers
    {
      "<leader>bS",
      function()
        Snacks.scratch.select()
      end,
      desc = "Select Scratch Buffer",
    },
    {
      "<leader>bd",
      function()
        Snacks.bufdelete()
      end,
      desc = "Delete Buffer",
    },
    {
      "<leader>bK",
      function()
        Snacks.bufdelete.all()
      end,
      desc = "Delete all buffers",
    },

    -- utilities
    {
      "<leader>un",
      function()
        Snacks.notifier.show_history()
      end,
      desc = "Open Notification History",
    },
    {
      "<leader>uN",
      function()
        Snacks.notifier.hide()
      end,
      desc = "Dismiss All Notifications",
    },

    -- files
    {
      "<leader>fR",
      function()
        Snacks.rename.rename_file()
      end,
      desc = "Rename File",
    },

    -- "jump to" key mappings
    -- may be overridden by lsp
    {
      "]]",
      function()
        Snacks.words.jump(vim.v.count1)
      end,
      desc = "Next Reference",
      mode = { "n", "t" },
    },
    {
      "[[",
      function()
        Snacks.words.jump(-vim.v.count1)
      end,
      desc = "Prev Reference",
      mode = { "n", "t" },
    },
  },

  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        -- Setup some globals for debugging (lazy-loaded)
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end
        vim.print = _G.dd -- Override print to use snacks for `:=` command

        -- Create some toggle mappings
        Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>ts")
        Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>tw")

        -- Utility mappings
        Snacks.toggle.diagnostics():map("<leader>ud")
        Snacks.toggle
          .option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
          :map("<leader>uc")
        Snacks.toggle.inlay_hints():map("<leader>uh")
        Snacks.toggle.indent():map("<leader>ug")

        -- add file rename hooks for other plugins
        vim.api.nvim_create_autocmd("User", {
          pattern = "MiniFilesActionRename",
          callback = function(event)
            Snacks.rename.on_rename_file(event.data.from, event.data.to)
          end,
        })
      end,
    })
  end,
}
