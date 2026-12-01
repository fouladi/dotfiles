-- todo-comments.nvim: highlights keywords like TODO, FIX, NOTE, ... in
-- comments (examples below) and can list them (:TodoTelescope, :TodoTrouble).
return {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TodoTelescope", "TodoTrouble", "TodoQuickFix", "TodoLocList" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
        -- TODO: do something
        -- FIX: this should be fixed
        -- BUG: This is a bug
        -- HACK: weird code warning
        -- NOTE: A note
        -- WARNING: Achtung
        -- PERF: fully optimised
        -- DONE: erledigt
        keywords = {
            DONE = { icon = "✓", color = "hint", alt = { "FIXED" } },
            FIX = { alt = { "BUG", "FIXIT", "ISSUE" } }, -- FIXED belongs to DONE
        },
        highlight = { comments_only = true },
    },
}
