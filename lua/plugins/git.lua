return {
    {
        "NeogitOrg/neogit",
        cmd = "Neogit",
        config = function()
            require("neogit").setup()
        end,
    },
    {
        "lewis6991/gitsigns.nvim",
        opts = { 
            on_attach = function(bufnr)
                local buf_opts = { buf = bufnr }
                local gitsigns = require('gitsigns');
                vim.keymap.set("n", "[gn", gitsigns.next_hunk, buf_opts)
            end
        }
    },
}
