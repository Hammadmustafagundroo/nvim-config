# My Neovim Configuration

A personal Neovim configuration built from scratch for a simple, fast, and
distraction-free editing experience. It provides file navigation, fuzzy
searching, syntax highlighting, and a terminal without turning Neovim into an
IDE.

## Features

- Kanagawa Dragon color scheme
- nvim-tree persistent file explorer
- bufferline buffer tabs
- which-key keymap discovery popup
- Telescope fuzzy finder and live grep
- Treesitter syntax parsing and highlighting
- Inline image rendering in Markdown and image files
- ToggleTerm floating terminal
- Explicit buffer and window management keymaps
- Committed `lazy-lock.json` for reproducible plugin versions

## Requirements

- Neovim 0.12+ (tested on 0.12.6)
- Git
- Tree-sitter CLI (`brew install tree-sitter-cli`)
- A C compiler and `make` (for building Treesitter parsers)
- ripgrep (`brew install ripgrep`) for Telescope live grep
- ImageMagick (`brew install imagemagick`) for image rendering
- A terminal that supports the Kitty graphics protocol (Ghostty, Kitty, or WezTerm)
- Treesitter `markdown` and `markdown_inline` parsers for Markdown images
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
   :TSInstall c cpp java javascript lua python markdown markdown_inline
   ```

Plugin updates are manual. Follow the update workflow in
[`docs/KEYMAPS.md`](docs/KEYMAPS.md) and commit the updated `lazy-lock.json`.

## Project Structure

```text
nvim/
├── init.lua
├── lazy-lock.json
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   └── KEYMAPS.md
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── autocmds.lua
    │   └── myplugins.lua
    └── plugins/
        ├── bufferline.lua
        ├── colorscheme.lua
        ├── filetree.lua
        ├── image.lua
        ├── telescope.lua
        ├── treesitter.lua
        ├── toggleterm.lua
        └── whichkey.lua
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
| `lua/plugins/bufferline.lua` | Buffer tabs with a file-explorer offset. |
| `lua/plugins/colorscheme.lua` | Kanagawa Dragon theme. |
| `lua/plugins/filetree.lua` | nvim-tree persistent file explorer. |
| `lua/plugins/image.lua` | Inline images in Markdown and image files via image.nvim. |
| `lua/plugins/telescope.lua` | Telescope with plenary.nvim. |
| `lua/plugins/treesitter.lua` | Treesitter parser setup and highlighting. |
| `lua/plugins/toggleterm.lua` | Floating terminal. |
| `lua/plugins/whichkey.lua` | Keymap discovery popup with Find and Buffer groups. |

## Documentation

See [`docs/KEYMAPS.md`](docs/KEYMAPS.md) for the complete keymap and command
reference, including troubleshooting notes. Keep that file updated whenever a
mapping or command workflow changes.

## Design Principles

- Built from scratch with `lazy.nvim`; this is not the LazyVim distribution.
- No LSP, autocomplete, AI assistance, automatic code actions, or formatting.
- Treesitter is used for syntax parsing and highlighting only.
- Plugins are added deliberately, not because they are popular.
- Keymaps are explicit and documented.
- Plugin versions are pinned in `lazy-lock.json`.

## Maintenance

Plugin versions are pinned in `lazy-lock.json`, and automatic updates are
disabled so the committed lockfile remains the source of truth. Update
deliberately and commit the lockfile afterward. The relevant commands are
listed in [`docs/KEYMAPS.md`](docs/KEYMAPS.md).

## License

MIT
