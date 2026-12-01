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
    },
}
