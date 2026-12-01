-- ts-comments.nvim: improves Neovim's built-in commenting (gc/gcc) with
-- Treesitter, so the right comment style is used in embedded languages
-- (e.g. JSX/TSX, Svelte, Vue).
return {
    "folke/ts-comments.nvim",
    event = "VeryLazy",
    opts = {
        langs = {
            dts = "// %s", -- device tree source files
        },
    },
}
