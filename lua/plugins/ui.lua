return {
    {
        "navarasu/onedark.nvim",
        priority = 1000, -- Ensure it loads first
        config = function() 
            local onedark = require('onedark')
            onedark.setup { 
                -- style = 'warmer',
                transparent = true,
            }
            onedark.load();
            vim.api.nvim_set_hl(0, "@variable", { link = "@variable.parameter" })
            vim.api.nvim_set_hl(0, "@lsp.type.variable", { link = "@variable.parameter" })
         end
    },
    {
        'Mofiqul/vscode.nvim',
        config = function()
            -- vim.cmd("hi clear")
            -- if vim.fn.exists("syntax_on") == 1 then
            --     vim.cmd("syntax reset")
            -- end
            -- local hi = function(group, opts)
            --     vim.api.nvim_set_hl(0, group, {
            --         fg = opts.foreground,
            --         bg = opts.background,
            --         underline = opts.attr == "underline",
            --         bold = opts.attr == "bold",
            --         italic = opts.attr == "italic",
            --     })
            -- end

            -- vim.cmd.colorscheme('onedark')
            -- vim.cmd.colorscheme('dark2026')

            -- local colors = {
            --     bg_dim = "#141518",
            --     bg0 = "#2c2e34",
            --     bg1 = "#33353f",
            --     bg2 = "#363944",
            --     bg3 = "#3be348",
            --     bg4 = "#414550",
            --     bg5 = "#444852",
            --     cyan = "#8dd0b6",
            --     bg_red = "#55393d",
            --     bg_green = "#394634",
            --     bg_blue = "#354157",
            --     bg_purple = "",
            --     bg_yellow = "",
            --     black = "#181819",
            --     red = "#fc5d7c",
            --     green = "#9ed072",
            --     blue = "#72cce8",
            --     purple = "#ba9cf3",
            --     yellow = "#eacb64",
            --     orange = "#f39660",
            --     filled_red = "#ff6077",
            --     filled_green = "#a7df78",
            --     filled_blue = "#85d3f2",
            --     fg = "#e2e2e3",
            --     grey = "#7F8490",
            --     grey_dim = "#595f6f",
            -- }
            -- hi("Whitespace", { foreground = colors.bg1 })
            -- hi("NonText", { foreground = colors.bg1 })
        end,
    },
    {
        "j-hui/fidget.nvim",
        event = "LspAttach",
        config = function()
            require("fidget").setup {}
        end,
    },
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup {
                options = {
                    component_separators = { left = '|', right = '|' },
                    section_separators = { left = '', right = '' },
                },
            }
        end,
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        ---@module "ibl"
        ---@type ibl.config
        opts = {
            indent = { char = "▏" },
            scope = { 
                enabled = true,
            }
        },
    }
}
