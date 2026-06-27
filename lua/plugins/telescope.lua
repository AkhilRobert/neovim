return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    event = "VeryLazy",
    cmd = "Telescope",
    config = function()
        local theme = "ivy"
        require("telescope").setup({
            defaults = {
                mappings = {
                    i = {
                        ["<C-u>"] = false,
                        ["<C-d>"] = false,
                    },
                },
            },
            extensions = {
                fzf = {
                    fuzzy = true,
                    override_generic_sorter = true,
                    override_file_sorter = true,
                    case_mode = "smart_case",
                },
            },
            pickers = {
                find_files = {
                    theme = theme,
                },
                diagnostics = {
                    theme = theme,
                },
                buffers = {
                    theme = theme,
                    ignore_current_buffer = true,
                    sort_lastused = true,
                    show_all_buffers = true,
                },
                live_grep = {
                    theme = theme,
                },
                resume = {
                    theme = theme,
                },
            },
        })
    end,
    keys = {
        { "ff", "<cmd>Telescope find_files<CR>" },
        { "fd", "<cmd>Telescope diagnostics<CR>" },
        { "fb", "<cmd>Telescope buffers<CR>" },
        { "f/", "<cmd>Telescope live_grep<CR>" },
        { "f'", "<cmd>Telescope resume<CR>" },
    },
}
