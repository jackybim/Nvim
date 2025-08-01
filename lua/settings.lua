-- Basic Neovim settings
vim.opt.number = true          -- Show absolute line numbers
vim.opt.relativenumber = true  -- Enable relative line numbers
vim.opt.wrap = false           -- Disable word wrap
vim.opt.linebreak = false      -- Prevent auto-breaking lines
vim.opt.scrolloff = 8          -- Keep cursor centered when scrolling
vim.opt.cursorline = true      -- Highlight the current line
vim.opt.termguicolors = true   -- Ensure colors are displayed correctly
vim.g.mapleader = " "          -- Set Space as the leader key
vim.opt.swapfile = false
vim.opt.updatetime = 300

vim.api.nvim_create_autocmd("FileType", {
    pattern = "python",
    callback = function()
        vim.opt.tabstop = 4
        vim.opt.shiftwidth = 4
        vim.opt.expandtab = true
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "html", "css", "javascript" },
    callback = function()
        vim.opt.tabstop = 2
        vim.opt.shiftwidth = 2
        vim.opt.expandtab = true
    end,
})
