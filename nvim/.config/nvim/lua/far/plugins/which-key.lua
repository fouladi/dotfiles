-- which-key.nvim: shows a popup with the available keybindings (and their
-- `desc`) after pressing a prefix key like <leader>, g, z, ...
return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
        vim.o.timeout = true
        vim.o.timeoutlen = 300 -- ms to wait for the next key before the popup shows
    end,
    opts = {}, -- default settings, see :help which-key.nvim
}
