local keymap = vim.keymap -- for conciseness
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf, silent = true }

        -- Keymaps for doc, definition, reference and code-action - see also comments in: mason.lua
        opts.desc = "Show LSP references"
        keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts)

        opts.desc = "Go to declaration"
        keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

        opts.desc = "Show LSP definition"
        keymap.set("n", "gd", vim.lsp.buf.definition, opts)

        opts.desc = "Show LSP implementations"
        keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts)

        opts.desc = "Show LSP type definitions"
        keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts)

        opts.desc = "See available code actions"
        keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

        opts.desc = "Show buffer diagnostics"
        keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)

        opts.desc = "Show line diagnostics"
        keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)

        opts.desc = "Go to previous diagnostic"
        keymap.set("n", "[d", function()
            vim.diagnostic.jump({ count = -1, float = true })
        end, opts)

        opts.desc = "Go to next diagnostic"
        keymap.set("n", "]d", function()
            vim.diagnostic.jump({ count = 1, float = true })
        end, opts)

        opts.desc = "Show documentation for what is under cursor"
        keymap.set("n", "K", vim.lsp.buf.hover, opts)

        opts.desc = "Restart LSP"
        keymap.set("n", "<leader>rs", "<cmd>lsp restart<CR>", opts)
    end,
})

-- vim.lsp.inlay_hint.enable(true)
local severity = vim.diagnostic.severity
vim.diagnostic.config({
    virtual_text = { current_line = true },
    virtual_lines = false,
    signs = {
        text = {
            [severity.ERROR] = " ",
            [severity.WARN] = " ",
            [severity.HINT] = "󰠠 ",
            [severity.INFO] = " ",
        },
    },
})

-- Switch between virtual_lines and (current-line) virtual_text, never both
-- (default: virtual_text). Showing both at once duplicates every message.
local function toggle_virtual_lines()
    local lines_on = vim.diagnostic.config().virtual_lines
    vim.diagnostic.config({
        virtual_lines = not lines_on,
        virtual_text = lines_on and { current_line = true } or false,
    })
end
keymap.set("n", "<leader>vl", toggle_virtual_lines, { desc = "Toggle diagnostic virtual lines" })
keymap.set("n", "<leader>bl", toggle_virtual_lines, { desc = "Toggle diagnostic virtual lines" })
