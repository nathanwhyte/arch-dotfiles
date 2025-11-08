-- An all-in-one fuzzy finder
-- https://github.com/nvim-telescope/telescope.nvim

return {
  'nvim-telescope/telescope.nvim',
  event = 'VimEnter',
  dependencies = {
    -- lua contrib for nvim
    -- https://github.com/nvim-lua/plenary.nvim
    'nvim-lua/plenary.nvim',

    -- telescope extensions
    -- https://github.com/nvim-telescope/telescope-ui-select.nvim
    'nvim-telescope/telescope-ui-select.nvim',

    -- highlight todo, notes, and more in comment blocks
    -- https://github.com/folke/todo-comments.nvim
    'folke/todo-comments.nvim',

    -- icon library
    -- https://github.com/nvim-tree/nvim-web-devicons
    { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },

    -- emacs-like file browser
    -- https://github.com/nvim-telescope/telescope-file-browser.nvim
    {
      'nvim-telescope/telescope-file-browser.nvim',
      dependencies = {
        -- An all-in-one fuzzy finder
        -- https://github.com/nvim-telescope/telescope.nvim
        'nvim-telescope/telescope.nvim',

        -- Lua contrib for nvim
        -- https://github.com/nvim-lua/plenary.nvim
        'nvim-lua/plenary.nvim',
      },
    },

    -- fzf integration for telescope
    -- https://github.com/nvim-telescope/telescope-fzf-native.nvim
    {
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make',
      cond = function()
        return vim.fn.executable 'make' == 1
      end,
    },
  },

  config = function()
    local fb_actions = require('telescope').extensions.file_browser.actions

    require('telescope').setup {
      pickers = {
        find_files = {
          no_ingore = true,
          hidden = false,
        },

        buffers = {
          theme = 'ivy',
          sort_mru = true,
        },

        lsp_references = {
          theme = 'dropdown',
          layout_config = {
            width = 0.7,
          },
        },

        current_buffer_fuzzy_find = {
          theme = 'ivy',
          previewer = false,
        },
      },

      extensions = {
        ['ui-select'] = {
          require('telescope.themes').get_dropdown(),
        },

        file_browser = {
          hijack_netrw = true,
          path = '%:p:h',
          select_buffer = true,
          mappings = {
            ['i'] = {
              ['<Tab>'] = fb_actions.open_dir,
            },
          },
        },
      },
    }

    pcall(require('telescope').load_extension, 'fzf')
    pcall(require('telescope').load_extension, 'ui-select')
    pcall(require('telescope').load_extension, 'file_browser')

    local builtin = require 'telescope.builtin'

    -- searches
    vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = 'Search help/docs tags' })
    -- vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = 'Search keymaps' })
    vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = 'Select Telescope search' })
    vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = 'Search current word' })
    -- vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Grep search' })
    vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = 'Search diagnostics' })
    -- vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = 'Resume search' })
    -- vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = 'Resume search' })
    -- vim.keymap.set('n', '<leader>sT', '<cmd>TodoTelescope<cr>', { desc = 'Search TODOs.' })

    -- files
    -- vim.keymap.set('n', '<leader>fr', builtin.oldfiles, { desc = 'Recent files' })
    -- vim.keymap.set('n', '<leader><space>', builtin.git_files, { desc = 'Project files' })
    -- vim.keymap.set('n', '<leader>,', builtin.buffers, { desc = 'Open buffers' })

    -- vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Search all files in cwd' })
    -- vim.keymap.set('n', '<leader>/', builtin.current_buffer_fuzzy_find, { desc = 'Fuzzy find in current buffer' })

    vim.keymap.set('n', '<space>.', function()
      require('telescope').extensions.file_browser.file_browser(require('telescope.themes').get_ivy {
        no_ignore = true,
        hidden = true,
        previewer = false,
      })
    end, { desc = 'File browser' })

    vim.keymap.set('n', '<leader>s/', function()
      builtin.live_grep {
        grep_open_files = true,
        prompt_title = 'Live Grep in Open Files',
      }
    end, { desc = 'Grep search in open buffers' })

    vim.keymap.set('n', '<leader>fp', function()
      builtin.find_files { cwd = vim.fn.stdpath 'config' }
    end, { desc = 'Search neovim config files' })
  end,
}
