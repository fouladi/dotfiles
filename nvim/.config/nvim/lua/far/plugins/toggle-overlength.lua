-- toggle-overlength.nvim: toggles highlighting of text beyond the max line
-- length (plus a colorcolumn) in the current window. Loaded on first toggle.
return {
    "fouladi/toggle-overlength.nvim",
    cmd = "ToggleHiOverLength",
    keys = {
        -- setup() maps the key itself; this entry only triggers lazy-loading
        { "<leader>th", desc = "Toggle overlength highlight" },
    },
    opts = {
        keymap = "<leader>th",
        columns = {
            { column = 80, guibg = "#3a3a00", ctermbg = "yellow" },
            { column = 100, guibg = "#4a2a00", ctermbg = "brown" },
            { column = 120, guibg = "#592929", ctermbg = "red" },
        },
    },
}
