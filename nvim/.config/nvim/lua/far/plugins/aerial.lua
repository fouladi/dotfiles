-- aerial.nvim: a code outline window (functions, classes, headings, ...)
-- for skimming and quick navigation. Symbols come from LSP or Treesitter.
return {
    "stevearc/aerial.nvim",
    -- loaded on first use of a command/key below (no `event`, which would
    -- load it on every startup anyway)
    cmd = { "AerialToggle", "AerialOpen", "AerialNavToggle", "AerialNext", "AerialPrev" },
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    opts = {},
    keys = {
        { "<leader>a", "<cmd>AerialToggle!<CR>", desc = "[A]erial toggle", mode = "n" },
        { "<F8>", "<cmd>AerialToggle!<CR>", desc = "[A]erial toggle", mode = "n" },
        { "<leader>A", "<cmd>AerialNavToggle<CR>", desc = "[A]erial nav toggle", mode = "n" },
    },
}
