local M = {}
local pick = require('telescope.builtin')

-- Resolve from the reviewed buffer, not the shell's starting directory.
-- .git can be a file when the agent uses a linked worktree.
function M.root()
  return vim.fs.root(0, '.git') or vim.fs.root(0, { 'package.json', 'Cargo.toml', 'go.mod' }) or vim.fn.getcwd()
end

function M.find_files()
  local opts = { cwd = M.root(), hidden = true, file_ignore_patterns = { '^%.git$', '^%.git/' } }
  if vim.fn.executable('rg') == 1 then
    opts.find_command = { 'rg', '--files', '--hidden', '--glob', '!.git' }
  end
  pick.find_files(opts)
end

function M.live_grep()
  pick.live_grep({ cwd = M.root() })
end

function M.worktree()
  vim.cmd.DiffviewOpen('-C=' .. vim.fn.fnameescape(M.root()), '--untracked-files=normal')
end

function M.next_hunk(direction)
  if vim.wo.diff then
    vim.cmd.normal({ args = { direction == 'next' and ']c' or '[c' }, bang = true })
  else
    require('gitsigns').nav_hunk(direction)
  end
end

function M.references()
  pick.lsp_references({ include_declaration = false, jump_type = 'never' })
end

return M
