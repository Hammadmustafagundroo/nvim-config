return {
    {
        "3rd/image.nvim",

        -- image.nvim normally builds a Lua rock for its FFI processor. The
        -- CLI processor only needs ImageMagick, so skip the build step.
        build = false,

        opts = {
            backend = "kitty",
            processor = "magick_cli",

            -- Render images in Markdown files and when opening image files
            -- directly. The other integrations are not used here.
            integrations = {
                markdown = {
                    enabled = true,
                },
                asciidoc = { enabled = false },
                typst = { enabled = false },
                neorg = { enabled = false },
                syslang = { enabled = false },
                org = { enabled = false },
                html = { enabled = false },
                css = { enabled = false },
            },
        },
    },
}
