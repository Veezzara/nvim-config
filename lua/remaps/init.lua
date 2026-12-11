local treesitter_installer = require('custom/treesitter-installer')
local splits = require('custom.splits')
local telescope_builtin = require('telescope.builtin')
local review = require('config.review')
local conform = require('conform')
local remapper = require('custom.remapper')
local maps_picker = require('custom.maps_picker')
local buffers = require('custom.buffers')

remapper.set_keymap('n', '<leader>so', ':write<CR> :source<CR>', { desc = 'Source file' })
remapper.set_keymap('n', '<leader>w', ':write<CR>', { desc = 'Write' })
remapper.set_keymap('n', '<leader>q', ':quit<CR>', { desc = 'Quit' })
remapper.set_keymap('n', '<leader>cf', conform.format, { desc = 'Format file' })
remapper.set_keymap('n', '<leader>nh', ':noh<CR>', { desc = 'Clear highlights' })

remapper.set_keymap('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move line up' })
remapper.set_keymap('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move line down' })

remapper.set_keymap('n', '<leader>bl', buffers.open, { desc = 'Buffers list' })
remapper.set_keymap('n', '<leader>ff', review.find_files, { desc = 'Find files' })
remapper.set_keymap('n', '<leader>lg', review.live_grep, { desc = 'Live grep' })
remapper.set_keymap('n', '<leader>rf', telescope_builtin.oldfiles, { desc = 'Recent files' })

remapper.set_keymap('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'Rename symbol' })
remapper.set_keymap('n', 'gs', vim.lsp.buf.signature_help, { desc = 'Signature help' })
remapper.set_keymap('n', 'gD', vim.lsp.buf.declaration, { desc = 'Declaration' })
remapper.set_keymap('n', 'go', vim.lsp.buf.type_definition, { desc = 'Type definition' })
remapper.set_keymap('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Open floating window' })
remapper.set_keymap('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'Code actions' })
remapper.set_keymap('i', '<C-Space>', vim.lsp.completion.get, { desc = 'Trigger LSP completion' })

remapper.set_keymap('n', '<leader>ld', telescope_builtin.lsp_definitions, { desc = 'Definitions list' })
remapper.set_keymap('n', '<leader>li', telescope_builtin.lsp_implementations, { desc = 'Implementations list' })
remapper.set_keymap('n', '<leader>lr', review.references, { desc = 'References' })
remapper.set_keymap('n', '<leader>lc', telescope_builtin.lsp_incoming_calls, { desc = 'Incoming calls' })
remapper.set_keymap('n', '<leader>ls', telescope_builtin.lsp_workspace_symbols, { desc = 'Workspace symbols' })
remapper.set_keymap('n', '<leader>lS', telescope_builtin.lsp_document_symbols, { desc = 'Document symbols' })

remapper.set_keymap('n', 'grr', review.references, { desc = 'Preview LSP references' })
remapper.set_keymap('n', '<leader>e', function()
  vim.cmd.Neotree('toggle', 'reveal', 'dir=' .. vim.fn.fnameescape(review.root()))
end, { desc = 'Toggle project tree and reveal file' })

remapper.set_keymap('n', '<leader>ti', treesitter_installer.install_treesitter_parser,
  { desc = 'Install Treesitter parser' })

remapper.set_keymap('n', '<leader>gd', review.worktree, { desc = 'Review working tree and index' })
remapper.set_keymap('n', '<leader>gq', '<Cmd>DiffviewClose<CR>', { desc = 'Close review tab' })
remapper.set_keymap('n', '<leader>gh', '<Cmd>Gitsigns preview_hunk<CR>', { desc = 'Preview hunk' })
remapper.set_keymap('n', '<leader>gf', '<Cmd>Gitsigns diffthis HEAD<CR>', { desc = 'Current file vs HEAD' })
remapper.set_keymap('n', ']c', function() review.next_hunk('next') end, { desc = 'Next change' })
remapper.set_keymap('n', '[c', function() review.next_hunk('prev') end, { desc = 'Previous change' })
remapper.set_keymap('n', '<leader>gs', ':G<CR>', { desc = 'Fugitive' })
remapper.set_keymap('n', '<leader>gcm', ':G commit<CR>', { desc = 'Git commit' })
remapper.set_keymap('n', '<leader>gp', ':G push<CR>', { desc = 'Git push' })

remapper.set_keymap('n', '<leader>gc', telescope_builtin.git_commits, { desc = 'Git commits' })
remapper.set_keymap('n', 'gbc', telescope_builtin.git_bcommits, { desc = 'Git buffer commits' })
remapper.set_keymap('n', 'gb', telescope_builtin.git_branches, { desc = 'Git branches' })

remapper.set_keymap('n', '<leader>rh', maps_picker.pick, { desc = 'Remapper help' })

remapper.set_keymap('n', '<leader>tt', ':botright split | terminal<CR>', { desc = 'New terminal' })
remapper.set_keymap('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Terminal normal mode' })

remapper.set_keymap('n', '<C-Up>', function() splits.resize('up') end, { desc = 'Resize split up' })
remapper.set_keymap('n', '<C-Down>', function() splits.resize('down') end, { desc = 'Resize split down' })
remapper.set_keymap('n', '<C-Left>', function() splits.resize('left') end, { desc = 'Resize split left' })
remapper.set_keymap('n', '<C-Right>', function() splits.resize('right') end, { desc = 'Resize split right' })
