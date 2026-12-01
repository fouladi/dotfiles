-- Autocompletion
--   * LuaSnip:           snippet engine (with VS Code-style snippets from friendly-snippets)
--   * nvim-cmp:          completion popup, fed by the sources below
--   * cmp_luasnip:       snippets as completion source
--   * cmp-nvim-lsp:      LSP suggestions as completion source
--   * cmp-buffer:        words of the current buffer as completion source
return {
    {
        "L3MON4D3/LuaSnip",
        lazy = true, -- loaded together with nvim-cmp
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
    },
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        -- completion sources must load together with nvim-cmp
        dependencies = {
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer", -- required by the { name = "buffer" } source below
        },
        config = function()
            local cmp = require("cmp")
            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                }, {
                    { name = "buffer" },
                }),
            })
        end,
    },
}
