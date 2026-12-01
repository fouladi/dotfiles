-- nvim-colorizer.lua: color highlighter, e.g. #Gold #00FF11 #234 Red
-- Paints color codes/names with their own color (no external dependencies).
local M = {
    "NvChad/nvim-colorizer.lua",
    event = { "BufReadPost", "BufNewFile" },
}

function M.config()
    require("colorizer").setup({
        filetypes = {
            "typescript",
            "typescriptreact",
            "javascript",
            "javascriptreact",
            "css",
            "html",
            "astro",
            "lua",
            "python",
            "markdown",
        },
        user_default_options = {
            names = true, -- Green
            rgb_fn = true, -- CSS rgb() and rgba() functions
            hsl_fn = true, -- CSS hsl() and hsla() functions
            tailwind = "both",
        },
        buftypes = {},
    })
end

return M
