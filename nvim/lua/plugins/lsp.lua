return {
    {
        "VonHeikemen/lsp-zero.nvim",
        branch = "v3.x",

        lazy = true,
        config = false,
    },

    -- LSP Support
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            { "hrsh7th/cmp-nvim-lsp" },
            { "williamboman/mason-lspconfig.nvim" },
            { "williamboman/mason.nvim" },
        },
        config = function()
            local lsp_zero = require("lsp-zero")
            lsp_zero.extend_lspconfig()

            lsp_zero.on_attach(function(client, bufnr)
                -- Sets up basic keybindings:
                -- 'K' for hover doc, 'gd' for definition, etc.
                lsp_zero.default_keymaps({ buffer = bufnr })
                local opts = { buffer = bufnr }

                -- 1. Jump to next/previous error
                vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
                vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)

                -- 2. Open error detail in a floating window (useful for long errors)
                vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, opts)

                -- 3. List all project errors in the Quickfix list
                vim.keymap.set("n", "<leader>vq", vim.diagnostic.setqflist, opts)
            end)

            require("mason").setup({})
            require("mason-lspconfig").setup({

                -- Add the servers you want installed by default here
                ensure_installed = { "lua_ls", "rust_analyzer", "gopls" },
                handlers = {
                    lsp_zero.default_setup,
                },
            })
        end,
    },

    -- Autocompletion
    {

        "hrsh7th/nvim-cmp",
        dependencies = {
            { "L3MON4D3/LuaSnip" },
        },
        config = function()
            local cmp = require("cmp")
            local cmp_action = require("lsp-zero").cmp_action()

            cmp.setup({
                mapping = cmp.mapping.preset.insert({

                    -- Use Enter to confirm completion
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),

                    -- Ctrl+Space to trigger completion menu
                    ["<C-Space>"] = cmp.mapping.complete(),

                    -- Navigate through the menu

                    ["<Tab>"] = cmp_action.tab_complete(),
                    ["<S-Tab>"] = cmp_action.select_prev_or_fallback(),
                }),
                sources = {
                    { name = "nvim_lsp" }, -- Show completions from LSP

                    { name = "buffer" }, -- Show completions from current file
                },
            })
        end,
    },
}
