-- Run / debug pytest tests from inside Neovim
return {
  'nvim-neotest/neotest',
  dependencies = {
    'nvim-neotest/nvim-nio',
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'nvim-neotest/neotest-python',
  },
  keys = {
    { '<leader>tt', function() require('neotest').run.run() end, desc = '[T]est nearest' },
    { '<leader>tf', function() require('neotest').run.run(vim.fn.expand '%') end, desc = '[T]est [F]ile' },
    { '<leader>tl', function() require('neotest').run.run_last() end, desc = '[T]est [L]ast' },
    { '<leader>td', function() require('neotest').run.run { strategy = 'dap' } end, desc = '[T]est [D]ebug nearest' },
    { '<leader>ts', function() require('neotest').summary.toggle() end, desc = '[T]est [S]ummary' },
    { '<leader>to', function() require('neotest').output.open { enter = true, auto_close = true } end, desc = '[T]est [O]utput' },
    { '<leader>tO', function() require('neotest').output_panel.toggle() end, desc = '[T]est [O]utput panel' },
    { '<leader>tS', function() require('neotest').run.stop() end, desc = '[T]est [S]top' },
  },
  config = function()
    require('neotest').setup {
      adapters = {
        require 'neotest-python' {
          runner = 'pytest',
          dap = { justMyCode = false }, -- step into library code (e.g. pydantic internals)
        },
      },
    }
  end,
}
