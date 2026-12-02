-- Formatting (replaces none-ls). ruff reads the project's own pyproject.toml / ruff.toml,
-- so saving a file in someone else's repo follows *their* style, not a hard-coded one.
return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd = 'ConformInfo',
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = { 'n', 'v' },
      desc = '[F]ormat buffer',
    },
  },
  opts = {
    formatters_by_ft = {
      python = { 'ruff_organize_imports', 'ruff_format' },
      lua = { 'stylua' },
      sh = { 'shfmt' },
      terraform = { 'terraform_fmt' },
      html = { 'prettier' },
      json = { 'prettier' },
      yaml = { 'prettier' },
      markdown = { 'prettier' },
    },
    formatters = {
      shfmt = { prepend_args = { '-i', '4' } },
    },
    format_on_save = function(bufnr)
      -- :let g:disable_autoformat = 1 (or b:disable_autoformat) to pause format-on-save
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      return { timeout_ms = 1000, lsp_format = 'fallback' }
    end,
  },
}
