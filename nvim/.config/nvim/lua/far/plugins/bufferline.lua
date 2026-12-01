-- bufferline.nvim: shows the open buffers as "tabs" at the top of the screen
-- (switch with <C-left>/<C-right>, see keymaps.lua)
return {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    version = "*",
    opts = {},
}
