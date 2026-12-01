-- vim-flog: interactive git log/branch graph viewer (built on fugitive)
return {
    "rbong/vim-flog",
    cmd = { "Flog", "Flogsplit", "Floggit" },
    dependencies = {
        "tpope/vim-fugitive",
    },
    keys = {
        { "<leader>gl", "<cmd>Flog<CR>", desc = "Git log graph (Flog)" },
    },
}
