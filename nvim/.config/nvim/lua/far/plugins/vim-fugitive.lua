-- vim-fugitive: a Git wrapper - run any git command with :Git, plus
-- diff/merge views, blame, staging from a status window, ...
return {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiff", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "GBrowse" },
    keys = {
        { "<leader>gd", "<cmd>Gdiff<CR>", desc = "Git diff" },
        { "<leader>gm", "<cmd>Gvdiffsplit!<CR>", desc = "Git merge diff (3-way)" },
    },
}
