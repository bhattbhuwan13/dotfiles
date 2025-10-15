vim.bo.textwidth = 72
vim.wo.colorcolumn = '73'
if not string.find(vim.bo.formatoptions or '', 't', 1, true) then
  vim.bo.formatoptions = (vim.bo.formatoptions or '') .. 't'
end
