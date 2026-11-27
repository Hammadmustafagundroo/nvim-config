# My Neovim Configuration

A personal Neovim configuration built from scratch for a simple, fast, and
distraction-free editing experience. It provides file navigation, fuzzy
searching, syntax highlighting, and a terminal without turning Neovim into an
IDE.

## Features

- Kanagawa Dragon color scheme
- Oil.nvim file explorer
- Telescope fuzzy finder and live grep
- Treesitter syntax parsing and highlighting
- ToggleTerm floating terminal
- Explicit buffer and window management keymaps
- Committed `lazy-lock.json` for reproducible plugin versions

## Requirements

- Neovim 0.12+ (tested on 0.12.6)
- Git
- Tree-sitter CLI (`brew install tree-sitter-cli`)
- A C compiler and `make` (for building Treesitter parsers)
- ripgrep (`brew install ripgrep`) for Telescope live grep
- `fd` (optional; Telescope prefers ripgrep when available)

The configuration is developed on macOS. On Linux, install a clipboard provider
such as `xclip` or `wl-clipboard` for the `unnamedplus` clipboard setting.

## Installation

1. Back up an existing configuration, if present:

   ```bash
   mv ~/.config/nvim ~/.config/nvim.backup
   ```

2. Clone the repository:

   ```bash
   git clone https://github.com/Hammadmustafagundroo/nvim-config.git ~/.config/nvim
   ```

3. Start Neovim. `lazy.nvim` bootstraps itself and installs the plugins:

   ```bash
   nvim
   ```

4. Install the Treesitter parsers you use:

   ```vim
   :TSInstall c cpp java javascript lua python
   ```

Plugin updates are manual. Run `:Lazy update` when you want them, then commit
the updated `lazy-lock.json`.

## Project Structure

```text
nvim/
├── init.lua
├── lazy-lock.json
├── README.md
├── LICENSE
├── .gitignore
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── autocmds.lua
    │   └── myplugins.lua
    └── plugins/
        ├── colorscheme.lua
        ├── oil.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── toggleterm.lua
```

Plugin specifications live in `lua/plugins/`. Each file returns a lazy.nvim
spec and is imported automatically by `{ import = "plugins" }`. The directory
is intentionally flat: with a small plugin set, one file per plugin is easier
to scan than nested categories.

## Configuration Overview

| File | Purpose |
| --- | --- |
| `init.lua` | Sets `Space` as leader, `\` as local leader, and loads the config modules. |
| `lua/config/options.lua` | Line numbers, indentation, search, splits, undo, clipboard, and UI defaults. |
| `lua/config/keymaps.lua` | All custom key mappings. |
| `lua/config/autocmds.lua` | Briefly highlights yanked text. |
| `lua/config/myplugins.lua` | Bootstraps lazy.nvim and imports `lua/plugins/`. |
| `lua/plugins/colorscheme.lua` | Kanagawa Dragon theme. |
| `lua/plugins/oil.lua` | Oil.nvim file explorer with devicons. |
| `lua/plugins/telescope.lua` | Telescope with plenary.nvim. |
| `lua/plugins/treesitter.lua` | Treesitter parser setup and highlighting. |
| `lua/plugins/toggleterm.lua` | Floating terminal. |

## Keymaps

Leader is `Space`; local leader is `\`.

### General

| Key | Action |
| --- | --- |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<Esc>` | Clear search highlight |

### Files and Search

| Key | Action |
| --- | --- |
| `<leader>e` | Open Oil file explorer |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Find open buffers |
| `<leader>fh` | Search help tags |

### Buffers

| Key | Action |
| --- | --- |
| `<leader>bn` | Next buffer |
| `<leader>bp` | Previous buffer |
| `<leader>bd` | Delete current buffer |

### Windows

| Key | Action |
| --- | --- |
| `<C-h>` | Move to left window |
| `<C-j>` | Move to lower window |
| `<C-k>` | Move to upper window |
| `<C-l>` | Move to right window |
| `<C-Up>` | Increase window height |
| `<C-Down>` | Decrease window height |
| `<C-Left>` | Decrease window width |
| `<C-Right>` | Increase window width |

### Terminal

| Key | Action |
| --- | --- |
| `<leader>t` | Toggle floating terminal |

To leave terminal mode, press `<C-\><C-n>`.

## Design Principles

- Built from scratch with `lazy.nvim`; this is not the LazyVim distribution.
- No LSP, autocomplete, AI assistance, automatic code actions, or formatting.
- Treesitter is used for syntax parsing and highlighting only.
- Plugins are added deliberately, not because they are popular.
- Keymaps are explicit and documented.
- Plugin versions are pinned in `lazy-lock.json`.

## Maintenance

- Open the plugin manager with `:Lazy`.
- Update plugins deliberately with `:Lazy update`, then commit `lazy-lock.json`.
- Check editor health with `:checkhealth`.
- Check Treesitter parsers with `:checkhealth nvim-treesitter`.
- Install or update parsers with `:TSInstall <language>` or `:TSUpdate`.

Automatic plugin updates are disabled so that the committed lockfile remains
the source of truth.

## Troubleshooting

- **`tree-sitter` not found:** install the CLI with
  `brew install tree-sitter-cli`.
- **No highlighting for a language:** install its parser with
  `:TSInstall <language>`.
- **`fd` not found warning:** harmless when ripgrep is installed; Telescope
  uses ripgrep first.

## License

MIT
