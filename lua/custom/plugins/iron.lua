return {
  {
    'hkupty/iron.nvim',
    config = function()
      local iron = require 'iron.core'

      iron.setup {
        config = {
          -- Whether a repl should be discarded or not
          scratch_repl = true,
          -- Your repl definitions come here
          repl_definition = {
            python = {
              -- Use the project's .venv Python when there is one, so `import <your package>` works
              command = function()
                local venv_py = vim.fn.getcwd() .. '/.venv/bin/python'
                return { vim.fn.executable(venv_py) == 1 and venv_py or 'python3' }
              end,
              -- Optional: Use IPython with specific flags
              -- command = { "ipython", "--no-autoindent" },
              format = require('iron.fts.common').bracketed_paste_python,
              env = { PYTHON_BASIC_REPL = '1' }, -- Required for Python 3.13+
            },
            sh = {
              -- Can be a table or a function that
              -- returns a table (see below)
              command = { 'zsh' },
            },
          },
          -- How the repl window will be displayed
          -- See below for more information
          -- repl_open_cmd = require('iron.view').bottom(40),
          repl_open_cmd = 'vertical botright 80 split',
        },
        -- Iron doesn't set keymaps by default anymore.
        -- You can set them here or manually add keymaps to the functions in iron.core
        -- All REPL keys live under <leader>i so they don't collide with
        -- Telescope (<leader>s), code actions (<leader>c) or rename (<leader>r).
        keymaps = {
          send_motion = '<leader>ic',
          visual_send = '<leader>ic',
          send_file = '<leader>if',
          send_line = '<leader>il',
          send_mark = '<leader>im',
          mark_motion = '<leader>iM',
          mark_visual = '<leader>iM',
          remove_mark = '<leader>id',
          cr = '<leader>i<cr>',
          interrupt = '<leader>ii',
          exit = '<leader>iq',
          clear = '<leader>ix',
        },
        -- If the highlight is on, you can change how it looks
        -- For the available options, check nvim_set_hl
        highlight = {
          italic = true,
        },
        ignore_blank_lines = true, -- ignore blank lines when sending visual select lines
      }

      -- iron also has a list of commands, see :h iron-commands for all available commands
      vim.keymap.set('n', '<leader>ir', '<cmd>IronRepl<cr>', { desc = 'Iron: open [R]EPL' })
      vim.keymap.set('n', '<leader>iR', '<cmd>IronRestart<cr>', { desc = 'Iron: [R]estart REPL' })
      vim.keymap.set('n', '<leader>iF', '<cmd>IronFocus<cr>', { desc = 'Iron: [F]ocus REPL' })
      vim.keymap.set('n', '<leader>ih', '<cmd>IronHide<cr>', { desc = 'Iron: [H]ide REPL' })
    end,
  },
}
