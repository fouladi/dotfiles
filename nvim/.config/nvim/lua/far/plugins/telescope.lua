-- telescope.nvim: fuzzy finder for files, buffers, grep results, LSP
-- symbols/references, diagnostics, ...
--   * telescope-fzf-native: native fzf sorter (faster and better matching)
--   * telescope-ui-select:  uses Telescope for vim.ui.select (e.g. code actions)
return {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-ui-select.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
        { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
        { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
        { "<leader><leader>", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
    },
    init = function()
        -- Telescope is lazy-loaded, so the ui-select extension would only take
        -- over vim.ui.select after the first :Telescope call. This stub loads
        -- Telescope on the first vim.ui.select call (e.g. <leader>ca); loading
        -- the extension replaces the stub with the real picker.
        ---@diagnostic disable-next-line: duplicate-set-field
        vim.ui.select = function(...)
            require("lazy").load({ plugins = { "telescope.nvim" } })
            return vim.ui.select(...)
        end
    end,
    config = function()
        local telescope = require("telescope")
        telescope.setup({
            extensions = {
                ["ui-select"] = {
                    require("telescope.themes").get_dropdown({}),
                },
            },
        })
        telescope.load_extension("ui-select")
        telescope.load_extension("fzf")
    end,
}
