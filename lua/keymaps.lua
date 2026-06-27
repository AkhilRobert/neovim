local opts = { noremap = true, silent = true }

-- Yank highlight
local yank_highlight = vim.api.nvim_create_augroup("yank_highlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
    pattern = { "*" },
    command = "lua vim.highlight.on_yank()",
    group = yank_highlight,
})

-- General keymaps
vim.keymap.set("n", "<C-h>", ":nohl<CR>", opts)
vim.keymap.set("n", "ss", "<cmd>vsplit<CR>", opts)
vim.keymap.set("n", "sS", "<cmd>split<CR>", opts)

-- Buffer management
local buf_group = vim.api.nvim_create_augroup("BufGroup", { clear = true })
vim.api.nvim_create_autocmd("BufEnter", {
    group = buf_group,
    callback = function(e)
        if vim.bo.modifiable then
            return
        end
        vim.bo[e.buf].buflisted = false
        vim.keymap.set("n", "q", "<cmd>bd<CR>", { noremap = true, silent = true, buffer = e.buf })
    end,
})
