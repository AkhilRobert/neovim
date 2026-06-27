local opts = { noremap = true, silent = true }

local lsp_attach_group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
    group = lsp_attach_group,
    callback = function(event)
        local buf_opts = vim.tbl_extend("keep", { buffer = event.buf }, opts)

        vim.keymap.set("n", "K",
            function() vim.lsp.buf.hover({ max_height = 30, max_width = 80, wrap_at = -1 }) end, buf_opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, buf_opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.references, buf_opts)
        vim.keymap.set("n", "<leader>lf", vim.lsp.buf.rename, buf_opts)
        vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, buf_opts)
        vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, buf_opts)
        vim.keymap.set("n", "<leader>ls", vim.lsp.buf.signature_help, buf_opts)
        vim.keymap.set("n", "<leader>le", function()
            local is_enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
            vim.lsp.inlay_hint.enable(not is_enabled, { bufnr = 0 })
            local status = not is_enabled and "Enabled" or "Disabled"
            print("Inlay Hints " .. status)
        end, buf_opts)
    end,
})
