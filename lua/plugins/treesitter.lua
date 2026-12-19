return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    dependencies = {
        {
            "nvim-treesitter/nvim-treesitter-textobjects",
            branch = "main",
            config = function()
                require("nvim-treesitter-textobjects").setup({
                    move = {
                        set_jumps = true,
                    },
                })

                local move = require("nvim-treesitter-textobjects.move")

                vim.keymap.set({ "n", "x", "o" }, "]m", function()
                    move.goto_next_start("@function.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "]c", function()
                    move.goto_next_start("@class.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "]M", function()
                    move.goto_next_end("@function.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "]C", function()
                    move.goto_next_end("@class.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "[m", function()
                    move.goto_previous_start("@function.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "[c", function()
                    move.goto_previous_start("@class.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "[M", function()
                    move.goto_previous_end("@function.outer", "textobjects")
                end)

                vim.keymap.set({ "n", "x", "o" }, "[C", function()
                    move.goto_previous_end("@class.outer", "textobjects")
                end)
            end,
        },
    },

    config = function()
        local treesitter = require("nvim-treesitter")

        local parsers = {
            "c",
            "cpp",
            "go",
            "rust",
            "lua",
            "vim",
            "vimdoc",
            "markdown",
            "markdown_inline",
        }

        treesitter.setup({})

        -- Replacement for old `ensure_installed`.
        -- install() is a no-op for parsers that are already installed.
        treesitter.install(parsers)

        -- Highlighting and indentation are no longer configured through
        -- nvim-treesitter.configs. Neovim handles highlighting directly.
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local ft = vim.bo[args.buf].filetype
                local lang = vim.treesitter.language.get_lang(ft) or ft

                if not vim.list_contains(parsers, lang) then
                    return
                end

                -- Tree-sitter highlighting
                pcall(vim.treesitter.start, args.buf, lang)

                -- Tree-sitter indentation, except C/C++ as before.
                if lang ~= "c" and lang ~= "cpp" then
                    vim.bo[args.buf].indentexpr =
                        "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}

-- return {
--     "nvim-treesitter/nvim-treesitter",
--     build = ":TSUpdate",
--     branch = "main",
--     dependencies = {
--         "nvim-treesitter/nvim-treesitter-textobjects",
--     },
--     config = function()
--         require("nvim-treesitter.configs").setup({
--             ensure_installed = {
--                 "c", "cpp", "go",
--                 "rust", "lua", "vim",
--                 "vimdoc", "markdown", "markdown_inline",
--             },
--             auto_install = true,
--             highlight = { enable = true },
--             indent = {
--                 enable = true,
--                 disable = { "c", "cpp" },
--             },
--             textobjects = {
--                 move = {
--                     enable = true,
--                     set_jumps = true,
--                     goto_next_start = {
--                         ["]m"] = "@function.outer",
--                         ["]c"] = "@class.outer",
--                     },
--                     goto_next_end = {
--                         ["]M"] = "@function.outer",
--                         ["]C"] = "@class.outer",
--                     },
--                     goto_previous_start = {
--                         ["[m"] = "@function.outer",
--                         ["[c"] = "@class.outer",
--                     },
--                     goto_previous_end = {
--                         ["[M"] = "@function.outer",
--                         ["[C"] = "@class.outer",
--                     },
--                 },
--             },
--         })
--     end,
-- }
