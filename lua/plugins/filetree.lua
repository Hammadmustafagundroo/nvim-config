return {
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            require("nvim-tree").setup({
                view = {
                    width = 30,
                    side = "left",
                    preserve_window_proportions = true,
                },

                renderer = {
                    group_empty = true,
                },

                filters = {
                    dotfiles = false,
                },

                update_focused_file = {
                    enable = true,
                    update_root = {
                        enable = false,
                    },
                },

                actions = {
                    open_file = {
                        quit_on_open = false,
                        resize_window = true,
                    },
                },

                hijack_cursor = true,
                sync_root_with_cwd = true,
            })
        end,
    },
}
