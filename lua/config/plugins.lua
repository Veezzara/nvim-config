local function gh(repo, opts)
  return vim.tbl_extend('force', { src = 'https://github.com/' .. repo }, opts or {})
end

vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('ConfigPack', { clear = true }),
  callback = function(ev)
    local data = ev.data
    if data.spec.name ~= 'telescope-fzf-native.nvim' or data.kind == 'delete' then
      return
    end
    if vim.fn.executable('make') ~= 1 then
      return -- Telescope's Lua sorters also work without the native extension.
    end
    local build = vim.system({ 'make' }, { cwd = data.path, text = true }):wait()
    if build.code ~= 0 then
      vim.notify('Telescope fzf build failed: ' .. (build.stderr or ''), vim.log.levels.WARN)
    end
  end,
})

vim.pack.add({
  gh('nvim-lua/plenary.nvim'),
  gh('MunifTanjim/nui.nvim'),
  gh('nvim-tree/nvim-web-devicons'),
  gh('catppuccin/nvim', { name = 'catppuccin' }),
  gh('nvim-lualine/lualine.nvim'),
  gh('lewis6991/gitsigns.nvim'),
  gh('petertriho/nvim-scrollbar'),
  gh('tpope/vim-fugitive'),
  gh('nvim-neo-tree/neo-tree.nvim', { version = 'v3.x' }),
  gh('sindrets/diffview.nvim'),
  gh('nvim-telescope/telescope-fzf-native.nvim'),
  gh('nvim-telescope/telescope.nvim'),
  gh('neovim/nvim-lspconfig'),
  gh('mason-org/mason.nvim'),
  gh('mason-org/mason-lspconfig.nvim'),
  gh('antosha417/nvim-lsp-file-operations'),
  gh('stevearc/conform.nvim'),
  gh('nvim-treesitter/nvim-treesitter', { version = 'main' }),
  gh('windwp/nvim-ts-autotag'),
})

vim.cmd.colorscheme('catppuccin')
require('lualine').setup()
require('gitsigns').setup({ current_line_blame = false })
require('scrollbar').setup({
  marks = { Cursor = { text = '-' } },
  handlers = { gitsigns = true },
})
require('neo-tree').setup({
  filesystem = {
    follow_current_file = { enabled = true, leave_dirs_open = false },
  },
})
require('diffview').setup({ enhanced_diff_hl = true })

local telescope = require('telescope')
telescope.setup({
  extensions = { fzf = { case_mode = 'smart_case' } },
})
pcall(telescope.load_extension, 'fzf')

local file_operations = require('lsp-file-operations')
file_operations.setup()
vim.lsp.config('*', { capabilities = file_operations.default_capabilities() })
require('mason').setup()
require('mason-lspconfig').setup()

require('conform').setup({
  default_format_opts = { lsp_format = 'fallback' },
  formatters_by_ft = {
    javascript = { 'prettierd', 'prettier', stop_after_first = true },
    typescript = { 'prettierd', 'prettier', stop_after_first = true },
    typescriptreact = { 'prettierd', 'prettier', stop_after_first = true },
  },
})
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('ConfigTreesitter', { clear = true }),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and #vim.api.nvim_get_runtime_file('parser/' .. lang .. '.*', false) > 0 then
      vim.treesitter.start(ev.buf, lang)
    end
  end,
})
require('nvim-ts-autotag').setup()
