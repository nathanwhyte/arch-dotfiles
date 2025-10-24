-- "Find the enemy and replace them with dark power."
-- https://github.com/nvim-pack/nvim-spectre

return {
  'nvim-pack/nvim-spectre',
  config = function()
    vim.keymap.set('n', '<leader>S', '<cmd>lua require("spectre").toggle()<CR>', {
      desc = 'Toggle Spectre',
    })
  end,
}
