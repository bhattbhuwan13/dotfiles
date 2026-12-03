-- Builds a ctags file when you open a project and updates it on every save.
-- Needs Universal Ctags: brew install universal-ctags
return {
  'ludovicchabant/vim-gutentags',
  init = function()
    -- Keep tag files in Neovim's cache folder instead of your repos
    vim.g.gutentags_cache_dir = vim.fn.stdpath 'cache' .. '/tags'
    vim.g.gutentags_ctags_exclude = { '.venv', 'venv', '.git', 'node_modules', 'build', 'dist', '__pycache__' }
  end,
}
