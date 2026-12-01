-- Installing and enabling language servers and tools
--   * mason.nvim:                 package manager for LSP servers, formatters,
--                                 linters and debuggers (:Mason)
--   * mason-lspconfig.nvim:       installs the servers below and enables them
--                                 automatically via vim.lsp.enable()
--   * mason-tool-installer.nvim:  installs formatters/linters/CLIs (non-LSP tools)
--   * nvim-lspconfig:             default configs (cmd, filetypes, root markers)
--                                 for all servers; overrides live in after/lsp/
return {
    {
        "williamboman/mason-lspconfig.nvim",
        opts = {
            -- list of servers for mason to install
            ensure_installed = {
                "ts_ls",
                "html",
                "lua_ls",
                "ruff",
                "ty",
            },
        },
        dependencies = {
            {
                "williamboman/mason.nvim",
                opts = {
                    ui = {
                        icons = {
                            package_installed = "✓",
                            package_pending = "➜",
                            package_uninstalled = "✗",
                        },
                    },
                },
            },
            "neovim/nvim-lspconfig",
        },
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = {
            ensure_installed = {
                "prettier", -- prettier (JavaScript,html,css ) formatter
                "stylua", -- lua formatter
                "ruff", -- python formatter
                "shfmt", -- bash/zsh formatter
                "shellcheck", -- bash/sh linter (also applies its fixes via conform)
                "google-java-format", -- Java formatter
                -- 64-bit tree-sitter CLI used by nvim-treesitter to compile
                -- parsers (Mason's bin dir is first on Neovim's PATH)
                "tree-sitter-cli",
            },
        },
        dependencies = {
            "williamboman/mason.nvim",
        },
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
    },
}
