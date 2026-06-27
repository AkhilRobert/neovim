return {
    "saghen/blink.cmp",
    version = "*",
    opts = {
        keymap = {
            preset = "default",
            ['<CR>'] = { 'select_and_accept', 'fallback' },
        },
        sources = {
            default = { "lsp", "path", "buffer" },
        },
        completion = {
            list = {
                selection = {
                    preselect = true,
                },
            },
        },
    },
}
