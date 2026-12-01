# Keymaps & Commands

Complete reference for the keymaps and commands used by this configuration.
Leader is `Space`; local leader is `\`.

Keep this file in sync whenever a mapping or command workflow changes.

## Keymaps

All keymaps are normal-mode mappings unless noted otherwise.

### General

| Key | Comment |
| --- | --- |
| `<leader>w` | Write the current buffer to disk. |
| `<leader>q` | Quit the current window. |
| `<Esc>` | Clear the current search highlight. |

### Files and Search

| Key | Comment |
| --- | --- |
| `<leader>e` | Toggle the nvim-tree file explorer. |
| `<leader>ff` | Find files with Telescope. |
| `<leader>fg` | Search text across files with Telescope live grep. |
| `<leader>fb` | List open buffers with Telescope. |
| `<leader>fh` | Search Neovim help tags with Telescope. |

### Buffers

| Key | Comment |
| --- | --- |
| `<leader>1` - `<leader>9` | Switch to buffer tab 1 through 9. |
| `<leader>0` | Switch to buffer tab 10. |
| `<leader>bn` | Switch to the next buffer. |
| `<leader>bp` | Switch to the previous buffer. |
| `<leader>bd` | Delete the current buffer. |

Bufferline displays the same buffers as tabs, and the number mappings follow
the tab order. A number with no matching tab does nothing. Use `<leader>fb`
(Telescope buffers) to reach tabs beyond the tenth.

### Windows

| Key | Comment |
| --- | --- |
| `<C-h>` | Move focus to the window on the left. |
| `<C-j>` | Move focus to the window below. |
| `<C-k>` | Move focus to the window above. |
| `<C-l>` | Move focus to the window on the right. |
| `<C-Up>` | Increase the current window height by two lines. |
| `<C-Down>` | Decrease the current window height by two lines. |
| `<C-Left>` | Decrease the current window width by two columns. |
| `<C-Right>` | Increase the current window width by two columns. |

### Terminal

| Key | Comment |
| --- | --- |
| `<leader>t` | Toggle the floating terminal. |
| `<C-\><C-n>` | In terminal mode, leave the terminal and return to normal mode. |

## Commands

### Editor

| Command | Comment |
| --- | --- |
| `:w` | Write the current buffer. |
| `:q` | Quit the current window. |
| `:wq` | Write the current buffer and quit. |
| `:qa` | Quit all windows. |
| `:bnext` | Move to the next buffer. |
| `:bprevious` | Move to the previous buffer. |
| `:bdelete` | Delete the current buffer. |
| `:nohlsearch` | Clear the current search highlight. |

### Plugin Management

| Command | Comment |
| --- | --- |
| `:Lazy` | Open the lazy.nvim plugin manager UI. |
| `:Lazy update` | Update installed plugins; commit `lazy-lock.json` afterward. |
| `:Lazy sync` | Install missing plugins and update installed ones. |
| `:Lazy restore` | Restore plugins to the revisions pinned in `lazy-lock.json`. |
| `:Lazy check` | Check whether plugin updates are available. |
| `:Lazy clean` | Remove plugins that are no longer in the configuration. |
| `:Lazy health` | Run lazy.nvim's health check. |
| `:Lazy log` | Show the lazy.nvim log. |

### Buffer Tabs (bufferline)

| Command | Comment |
| --- | --- |
| `:BufferLineCycleNext` | Switch to the next buffer tab. |
| `:BufferLineCyclePrev` | Switch to the previous buffer tab. |
| `:BufferLinePick` | Pick a buffer tab by letter. |
| `:BufferLinePickClose` | Pick a buffer tab to close. |
| `:BufferLineCloseOthers` | Close all other buffer tabs. |
| `:BufferLineCloseLeft` | Close all buffer tabs to the left. |
| `:BufferLineCloseRight` | Close all buffer tabs to the right. |
| `:BufferLineMoveNext` | Move the current buffer tab right. |
| `:BufferLineMovePrev` | Move the current buffer tab left. |
| `:BufferLineTogglePin` | Pin or unpin the current buffer tab. |

### File Explorer (nvim-tree)

| Command | Comment |
| --- | --- |
| `:NvimTreeToggle` | Toggle the file tree. |
| `:NvimTreeOpen` | Open the file tree. |
| `:NvimTreeClose` | Close the file tree. |
| `:NvimTreeFocus` | Focus the file tree. |
| `:NvimTreeFindFile` | Reveal the current file in the tree. |
| `:NvimTreeRefresh` | Refresh the tree contents. |
| `:NvimTreeCollapse` | Collapse all open directories. |

### Search (Telescope)

| Command | Comment |
| --- | --- |
| `:Telescope find_files` | Open the file finder. |
| `:Telescope live_grep` | Search file contents with ripgrep. |
| `:Telescope buffers` | List open buffers. |
| `:Telescope help_tags` | Search Neovim help tags. |

### Terminal (ToggleTerm)

| Command | Comment |
| --- | --- |
| `:ToggleTerm` | Toggle the terminal window. |
| `:ToggleTerm direction=float` | Open the terminal as a floating window. |

### Treesitter

| Command | Comment |
| --- | --- |
| `:TSInstall <language>` | Install a Treesitter parser. |
| `:TSUpdate` | Update all installed Treesitter parsers. |
| `:TSUninstall <language>` | Remove a Treesitter parser. |
| `:checkhealth nvim-treesitter` | Check parser, query, and CLI health. |

### Keymap Discovery (which-key)

| Command | Comment |
| --- | --- |
| `:checkhealth which-key` | Check which-key health. |

Press `<leader>` and pause to list the mappings available under it. The
`<leader>f` and `<leader>b` prefixes are labeled "Find" and "Buffer".

### Images (image.nvim)

| Command | Comment |
| --- | --- |
| `:ImageReport` | List the images rendered in the current buffer. |

Images render automatically in Markdown files and when opening image files
directly; no keymap is required.

### Diagnostics

| Command | Comment |
| --- | --- |
| `:checkhealth` | Run all Neovim health checks. |
| `:messages` | Show recent messages and errors. |

## Troubleshooting

| Symptom | Comment |
| --- | --- |
| `tree-sitter` not found | Install the CLI with `brew install tree-sitter-cli`. |
| No highlighting for a language | Install its parser with `:TSInstall <language>`. |
| `fd` not found warning | Harmless when ripgrep is installed; Telescope uses ripgrep first. |
| which-key popup does not appear | Press `<leader>` and pause briefly; the popup appears after a short delay. |
| Images do not appear | Use a Kitty-graphics terminal (Ghostty, Kitty, or WezTerm) and install ImageMagick with `brew install imagemagick`. |
| Markdown images do not render | Install the `markdown` and `markdown_inline` Treesitter parsers with `:TSInstall markdown markdown_inline`. |
| Plugin versions changed unexpectedly | Automatic updates are disabled; check `:Lazy` and `lazy-lock.json`. |
