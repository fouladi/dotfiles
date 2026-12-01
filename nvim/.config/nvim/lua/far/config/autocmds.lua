local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup("UserAutocmds", { clear = true })

--
-- Code formatters for languages NOT covered by conform.nvim
--
autocmd("FileType", {
    group = augroup,
    pattern = { "text" },
    callback = function()
        vim.keymap.set("n", "<leader>p", ":%!fmt -75 -s -<CR>", { buffer = true, silent = true, desc = "Format text" })
    end,
})
autocmd("FileType", {
    group = augroup,
    pattern = { "proto" },
    callback = function()
        vim.keymap.set("n", "<leader>p", ":%!prototool format %<CR>", { buffer = true, silent = true, desc = "Format proto" })
    end,
})
autocmd("FileType", {
    group = augroup,
    pattern = { "toml" },
    callback = function()
        vim.keymap.set("n", "<leader>p", ":%!toml-fmt %<CR>", { buffer = true, silent = true, desc = "Format toml" })
    end,
})

-- spellcheck in md
autocmd("FileType", {
    group = augroup,
    pattern = "markdown",
    callback = function()
        vim.opt_local.spell = true
        vim.opt_local.wrap = true
    end,
})

-- disable automatic comment on newline
autocmd("FileType", {
    group = augroup,
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- highlight text on yank
autocmd("TextYankPost", {
    group = augroup,
    pattern = "*",
    callback = function()
        vim.hl.on_yank({ timeout = 300 })
    end,
})

-- restore cursor pos on file open (not for commit messages / rebase todos,
-- they should always start at the top)
autocmd("BufReadPost", {
    group = augroup,
    pattern = "*",
    callback = function(args)
        -- match by file name: 'filetype' may not be set yet at this point
        local name = vim.fs.basename(vim.api.nvim_buf_get_name(args.buf))
        if name == "COMMIT_EDITMSG" or name == "git-rebase-todo" then
            return
        end
        local line = vim.fn.line("'\"")
        if line > 1 and line <= vim.fn.line("$") then
            vim.cmd("normal! g'\"")
        end
    end,
})
