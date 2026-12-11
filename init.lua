if vim.fn.has('nvim-0.13') ~= 1 then
  error('This configuration requires Neovim 0.13 or newer')
end

vim.g.mapleader = ' '

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = 'yes'
vim.opt.winborder = 'rounded'

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.scrolloff = 8
vim.opt.clipboard = 'unnamedplus'
vim.opt.undofile = true

vim.opt.completeopt = { 'menu', 'popup', 'noselect' }

vim.opt.autoread = true

local group = vim.api.nvim_create_augroup('ConfigLsp', { clear = true })
vim.api.nvim_create_autocmd('LspAttach', {
  group = group,
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/completion', ev.buf) then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

vim.diagnostic.config({ update_in_insert = true })

require('config.plugins')
require('remaps')
