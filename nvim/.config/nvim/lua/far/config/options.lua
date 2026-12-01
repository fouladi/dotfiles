local opt = vim.opt

vim.g.mapleader = "," -- NOTE: Set leader to comma -  reverse char search

opt.shortmess = "aTIF" -- No welcome-message, silent
opt.smartindent = true -- smart autoindenting when starting a new line
opt.wrap = false -- turn-off wrapping - for XML necessary
opt.undofile = true -- saves undo history to an undo file
opt.spelllang = "en,de" -- spelling English and German
opt.spellsuggest = "5" -- maximum number of suggestions
opt.tabstop = 4 -- indentation levels every four columns
opt.expandtab = true -- convert all tabs typed to spaces
opt.shiftwidth = 4 -- indent/outdent by four columns
opt.shiftround = true -- indent/outdent to nearest tabstop
opt.ignorecase = true -- if search term has at least one capital letter
opt.smartcase = true --          then case-insensitiv else case-sensitive
opt.number = false -- line numbers off by default (toggle with <leader>nn)
opt.termguicolors = true -- enable 24-bit RGB colors (required by colorizer, bufferline, etc.)
opt.updatetime = 250 -- faster CursorHold (gitsigns blame, LSP highlights); default 4000ms

-- Copy/Paste --
-- Copy via 'OSC 52' (works over SSH), but paste from the unnamed register
-- and rely on wezterm/ghostty's own paste-from-clipboard instead: OSC 52
-- paste requests are slow or blocked by most terminals.
opt.clipboard = "unnamedplus"

local function paste()
    return {
        vim.fn.split(vim.fn.getreg(""), "\n"),
        vim.fn.getregtype(""),
    }
end

vim.g.clipboard = {
    name = "OSC 52",
    copy = {
        ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
        ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
        ["+"] = paste,
        ["*"] = paste,
    },
}
