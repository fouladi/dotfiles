-- numb.nvim: peeks lines of the buffer in a non-obtrusive way - typing
-- `:42` scrolls to line 42 as a preview; <CR> jumps, <Esc> returns.
return {
    "nacro90/numb.nvim",
    event = "CmdlineEnter", -- only needed once a ':' command line is opened
    opts = {
        show_numbers = true, -- Enable 'number' for the window while peeking
        show_cursorline = true, -- Enable 'cursorline' for the window while peeking
    },
}
