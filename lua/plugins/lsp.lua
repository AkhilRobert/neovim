local language_servers = { "rust_analyzer" }

return {
    {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = language_servers,
            })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason-lspconfig.nvim",
            "saghen/blink.cmp",
        },
        config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()
            local servers = language_servers
            for _, server in ipairs(servers) do
                if server == "gopls" then
                    vim.lsp.config(server, {
                        capabilities = capabilities,
                        settings = {
                            gopls = {
                                env = {
                                    CGO_ENABLED = "0",
                                },
                            },
                        },
                    })
                elseif server == "rust_analyzer" then
                    vim.lsp.config(server, {
                        capabilities = capabilities,
                        settings = {
                            ["rust-analyzer"] = {
                                check = {
                                    command = "clippy",
                                },
                            },
                        },
                    })
                else
                    vim.lsp.config(server, {
                        capabilities = capabilities,
                    })
                end
            end
        end,
    },
}
