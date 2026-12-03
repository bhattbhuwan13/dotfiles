-- lazygit in a floating window. Needs the lazygit program: brew install lazygit
return {
  'kdheepak/lazygit.nvim',
  cmd = { 'LazyGit', 'LazyGitCurrentFile', 'LazyGitFilter', 'LazyGitFilterCurrentFile' },
  dependencies = { 'nvim-lua/plenary.nvim' },
  keys = {
    { '<leader>gg', '<cmd>LazyGit<cr>', desc = 'Lazy[G]it' },
    { '<leader>gf', '<cmd>LazyGitFilterCurrentFile<cr>', desc = 'Lazy[G]it: current [F]ile history' },
  },
}
