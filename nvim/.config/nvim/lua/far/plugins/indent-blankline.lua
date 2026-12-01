-- indent-blankline.nvim (ibl): vertical indentation guides.
-- Disabled by default; toggle with <leader>ti (loads the plugin on first use).
return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    cmd = { "IBLToggle", "IBLEnable" },
    keys = {
        { "<leader>ti", "<cmd>IBLToggle<CR>", silent = true, desc = "Toggle indent guides" },
    },
    opts = {
        enabled = false, -- disables indent-blankline at file opening
        scope = {
            show_start = false,
            show_end = false,
        },
        exclude = {
            filetypes = {
                "help",
                "git",
                "markdown",
                "snippets",
                "text",
                "gitconfig",
                "alpha",
                "dashboard",
                "", -- for all buffers without a file type
            },
            buftypes = { "terminal" },
        },
        indent = {
            tab_char = "▎",
            char = { "|", "¦", "┆", "┊" },
            smart_indent_cap = true,
        },
        whitespace = {
            remove_blankline_trail = true,
        },
    },
}
