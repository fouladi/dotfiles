-- log-highlight.nvim: syntax highlighting for log files (timestamps,
-- log levels, IPs, paths, ...)
return {
    {
        "fei6409/log-highlight.nvim",
        event = "BufRead *.log",
        opts = {},
    },
}
