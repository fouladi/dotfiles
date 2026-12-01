-- treesj: splitting/joining blocks of code (arrays, tables, arguments, ...)
-- e.g. `{ a = 1, b = 2 }` <-> one entry per line, toggled with <leader>j
return {
    "Wansmer/treesj",
    keys = {
        { "<leader>j", "<cmd>TSJToggle<cr>", desc = "Join Toggle" },
    },
    opts = { use_default_keymaps = false, max_join_length = 150 },
}
