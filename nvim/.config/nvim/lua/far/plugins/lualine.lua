-- lualine.nvim: the statusline (mode, git branch, diagnostics, file info, ...)
return {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            globalstatus = true, -- one statusline for all windows
        },
    },
}
