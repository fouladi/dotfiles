-- neo-tree.nvim: file explorer sidebar (and a floating buffer list)
return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    keys = {
        { "<leader>e", "<cmd>Neotree filesystem reveal left<CR>", desc = "Reveal file explorer" },
        { "<leader>bf", "<cmd>Neotree buffers reveal float<CR>", desc = "Reveal buffer list" },
    },
    opts = {
        close_if_last_window = true,
        window = {
            width = 30,
        },
        buffers = {
            follow_current_file = { enabled = true },
        },
        filesystem = {
            follow_current_file = { enabled = true },
            filtered_items = {
                hide_dotfiles = false,
                hide_gitignored = false,
                hide_by_name = {
                    "node_modules",
                },
                never_show = {
                    ".DS_Store",
                    "thumbs.db",
                },
            },
        },
    },
}
