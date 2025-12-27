-- nvim/init.lua

require("config.lazy") -- calls lua/lazy.lua
-- load plugins
require("lazy").setup("plugins.plugins")

require("plugins")

-- Indentation and tabs
vim.opt.autoindent = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- vim.cmd("colorscheme default")
vim.cmd("colorscheme everforest")
-- vim.cmd("colorscheme github_dark_dimmed")

-- #3E4042
vim.api.nvim_set_hl(0, "Normal", { bg = "#2D2D2D" })
vim.opt.termguicolors = true

-- Color column at 80
vim.opt.colorcolumn = "80"

vim.opt.wrap = false
vim.wo.linebreak = true
vim.wo.showbreak = "↪ "
vim.opt.textwidth = 80

-- Line numbers
vim.opt.number = true

-- Enable syntax highlighting
vim.cmd("syntax on")

-- Correct autocmd
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        local fo = vim.bo.formatoptions
        fo = fo:gsub("c", "")  -- remove 'c'
        fo = fo:gsub("r", "")  -- remove 'r'
        fo = fo:gsub("o", "")  -- remove 'o'
        vim.bo.formatoptions = fo
    end,
})

vim.diagnostic.config({
    virtual_text = {
        prefix = '', -- Optional: A bullet point icon for the message
        source = 'always', -- Show source name
        update_in_insert = false, -- Don't update when typing in insert mode
    },
    signs = true, -- The red E you are already seeing
    update_in_insert = false,
    underline = true,
    severity_sort = true,
    float = {
        border = 'rounded', -- Make the hover pop-up look nice
        source = 'always',
        header = '',
    },
})


-- Insert mode mapping: 'ii' exits to normal mode
vim.keymap.set("i", "ii", "<Esc>", { noremap = true, silent = true })
-- Manual Viewing of Errors using Hover
vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', { desc = 'LSP Hover' })
vim.keymap.set('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>', { desc = 'Go to previous diagnostic' })
vim.keymap.set('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>', { desc = 'Go to next diagnostic' })

-- Insert mode: Shift+Enter goes to end of line
vim.keymap.set('i', '<LocalLeader>e', '<Esc>A', { noremap = true, silent = true })

