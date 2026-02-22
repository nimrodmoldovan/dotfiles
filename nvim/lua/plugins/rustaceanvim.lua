return {
    {
        'mrcjkb/rustaceanvim',
        version = '^5', -- Use the latest major version
        lazy = false, -- This plugin is already lazy
        config = function()
            vim.g.rustaceanvim = {
                -- Server configuration
                server = {
                    on_attach = function(client, bufnr)
                        -- You can add custom keymaps here
                        vim.keymap.set("n", "<Leader>ca", function() vim.cmd.RustLsp('codeAction') end,
                            { buffer = bufnr, desc = "Rust Code Action" })
                        vim.keymap.set("n", "K", function() vim.cmd.RustLsp({ 'hover', 'actions' }) end,
                            { buffer = bufnr, desc = "Rust Hover Actions" })
                    end,
                    default_settings = {
                        -- rust-analyzer specific settings
                        ['rust-analyzer'] = {
                            checkOnSave = {
                                command = "clippy", -- Use clippy instead of check
                            },
                            procMacro = {
                                enable = true,
                            },
                        },
                    },
                },
            }
        end
    },
}
