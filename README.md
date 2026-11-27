# My Neovim Configuration

My personal Neovim configuration built from scratch for a simple, minimal, and distraction-free development experience.

## Features

- 🎨 Kanagawa Dragon
- 📁 Oil.nvim
- 🔎 Telescope
- 🌳 Treesitter
- 💻 ToggleTerm
- 📑 Custom buffer management
- 🪟 Custom window navigation

## Structure

nvim/
├── init.lua
├── README.md
├── .gitignore
├── lazy-lock.json
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── autocmds.lua
    │   └── myplugins.lua
    └── plugins/
        ├── theme.lua
        ├── oil.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── terminal.lua

## Installation

If `~/.config/nvim` already exists and you want to keep it, back it up first:

mv ~/.config/nvim ~/.config/nvim.backup

Clone the repository:

git clone https://github.com/Hammadmustafagundroo/nvim-config.git ~/.config/nvim

Start Neovim:

nvim

Plugins will be installed automatically by lazy.nvim. Updates are manual: run `:Lazy update` when you want them.

Install the Treesitter parsers you use:

```vim
:TSInstall c cpp java javascript lua python
```

## Philosophy

Keep the editor powerful without turning it into an IDE.

No LSP, autocomplete, AI suggestions, or automatic code assistance.

## Requirements

- Neovim 0.12+
- Git
- Tree-sitter CLI (`brew install tree-sitter-cli`)
- A C compiler and `make` (for Tree-sitter parser builds)
- ripgrep (required for Telescope live grep)
- `fd` (optional; Telescope prefers ripgrep)

## License

MIT
