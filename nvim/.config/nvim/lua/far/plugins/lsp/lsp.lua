-- LSP client setup (servers are enabled by mason-lspconfig, see mason.lua;
-- keymaps and diagnostics config are in far/lsp.lua)
--   * cmp-nvim-lsp:              advertises nvim-cmp's completion capabilities to all servers
--   * nvim-lsp-file-operations:  lets servers update imports when files are
--                                renamed/moved in neo-tree
--   * lazydev.nvim:              configures lua_ls for Neovim config/plugin development
--                                (vim.* API, plugin types); only loaded for Lua files
return {
    {
        "hrsh7th/cmp-nvim-lsp",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            { "antosha417/nvim-lsp-file-operations", config = true },
        },
        config = function()
            -- used to enable autocompletion (assign to every lsp server config)
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Add capabilities for ALL clients
            vim.lsp.config("*", {
                capabilities = capabilities,
            })
        end,
    },
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {},
    },
}
