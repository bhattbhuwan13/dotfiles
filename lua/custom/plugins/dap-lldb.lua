-- C / C++ / Rust debugging through CodeLLDB (uses nvim-dap)
return {
  'julianolf/nvim-dap-lldb',
  dependencies = { 'mfussenegger/nvim-dap' },
  ft = { 'rust', 'c', 'cpp' },
  opts = {}, -- no codelldb_path needed: the plugin finds Mason's copy
  keys = {
    {
      '<leader>dT',
      function()
        require('dap-lldb').debug_test()
      end,
      ft = 'rust',
      desc = 'Debug: Rust [T]est under cursor',
    },
  },
}
