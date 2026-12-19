require("hover")

local opts = { noremap = true, silent = true }

local function show_diagnostics()
    local indent, dot_hl
    local buf, win = vim.diagnostic.open_float({
        border = "solid",
        header = "",
        max_width = 90,
        max_height = 20,
        severity_sort = true,
        source = "if_many",
        prefix = function(d, index, total)
            local hl = ({ "DiagnosticError", "DiagnosticWarn", "DiagnosticInfo", "DiagnosticHint" })[d.severity]
            if total == 1 then
                -- Neovim indents continuation lines by byte count, so draw the dot over spaces.
                indent, dot_hl = 2, hl
                return "  ", hl
            end
            indent = #tostring(total) + 3
            return string.format("%-" .. indent .. "s", "[" .. index .. "]"), hl
        end,
        suffix = function(d)
            local code = d.code and tostring(d.code)
            if code and not d.message:find(code, 1, true) then
                return "  [" .. code .. "]", "@punctuation.delimiter"
            end
            return "", "NormalFloat"
        end,
    })
    if not win or win == vim.api.nvim_get_current_win() then return end

    local ns = vim.api.nvim_create_namespace("diagnostic-markers")
    if dot_hl then
        vim.api.nvim_buf_set_extmark(buf, ns, 0, 0, {
            virt_text = { { "●", dot_hl } }, virt_text_pos = "overlay",
        })
    else
        for row, line in ipairs(vim.api.nvim_buf_get_lines(buf, 1, -1, false)) do
            if line:match("^%[%d+%] ") then
                vim.api.nvim_buf_set_extmark(buf, ns, row, 0, {
                    virt_lines = { { { " " } } }, virt_lines_above = true,
                })
            end
        end
    end
    vim.wo[win].breakindentopt = "column:" .. indent
    local height = vim.api.nvim_win_text_height(win, { max_height = 20 }).all
    vim.api.nvim_win_set_height(win, math.min(height, 20))
    vim.fn.matchadd("String", [[`[^`]*`]], 10, -1, { window = win })
    vim.wo[win].winhighlight = table.concat({
        "FloatBorder:NormalFloat", "DiagnosticFloatingError:NormalFloat",
        "DiagnosticFloatingWarn:NormalFloat", "DiagnosticFloatingInfo:NormalFloat",
        "DiagnosticFloatingHint:NormalFloat",
    }, ",")
end

local lsp_attach_group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
    group = lsp_attach_group,
    callback = function(event)
        local buf_opts = vim.tbl_extend("keep", { buffer = event.buf }, opts)

        vim.keymap.set("n", "K", vim.lsp.buf.hover, buf_opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, buf_opts)
        vim.keymap.set("n", "gi", function()
            require("telescope.builtin").lsp_references(require("telescope.themes").get_ivy({
                path_display = { "tail" },
                trim_text = true,
                include_current_line = true,
                jump_type = "never",
            }))
        end, buf_opts)
        vim.keymap.set("n", "<leader>lf", vim.lsp.buf.rename, buf_opts)
        vim.keymap.set("n", "<leader>ld", show_diagnostics, buf_opts)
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
