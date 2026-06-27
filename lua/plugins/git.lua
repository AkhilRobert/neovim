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
    },
}
