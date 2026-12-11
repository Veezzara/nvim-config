# Neovim config for code review

Requires Neovim **0.13+** and Git. Install `ripgrep` for project search. `make`
and a C compiler are optional for Telescope's native sorter; a C compiler and
`tree-sitter` CLI are needed to install additional Tree-sitter parsers.

## Try it without replacing your usual config

On Linux, clone into a separate app directory, then open a file from the
project you want to review:

```sh
git clone -b review-vim-pack https://github.com/Veezzara/nvim-config.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim-review"
NVIM_APPNAME=nvim-review nvim path/to/project/file
```

`vim.pack` installs the locked versions on first launch. Use `:packupdate`
to review later updates. The separate app name also isolates plugin data
and Mason's installed language servers. For TypeScript/TSX, install
`typescript-language-server` with `:MasonInstall typescript-language-server`
(requires Node.js and npm), then reopen the file. Check attachment with
`:checkhealth vim.lsp`.

## Review flow

| Keys | Action |
| --- | --- |
| `Space e` | Toggle the project tree and reveal the current file |
| `Space ff` / `Space lg` | Find files / search text from the current file's Git root |
| `Space gd` | Open the working-tree review tab: unstaged, staged, and untracked files |
| `Space gq` | Close the review tab |
| `]c` / `[c` | Go to the next / previous change in the current file |
| `Space gh` / `Space gf` | Preview a hunk / compare the current file with HEAD |
| `grr` or `Space lr` | Find LSP references with a Telescope preview; Enter jumps |
| `Space ld` / `Space li` | Preview definitions / implementations |
| `Space ls` / `Space lS` | Search workspace / document symbols |

In the review tab, focus the file list and use `j` / `k` then Enter to select a
file. This view reviews changes in the working tree and index. To also compare
against an earlier commit, use `:DiffviewOpen <revision>`.

Neovim watches open files for external changes with `autoread`. Unsaved buffer
edits aren't silently overwritten.
