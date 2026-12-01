-- inc-rename.nvim: LSP rename with a live preview of all occurrences while
-- typing the new name. The input popup comes from noice.nvim
-- (`presets.inc_rename`, see noice.lua).
return {
    "smjonas/inc-rename.nvim",
    cmd = "IncRename",
    keys = {
        {
            "<leader>rn",
            function()
                -- prefill the command with the word under the cursor
                return ":IncRename " .. vim.fn.expand("<cword>")
            end,
            expr = true,
            desc = "Incremental rename",
        },
    },
    opts = {},
}
