-- lua/plugins/lsp/lsp.lua
return {
    "neovim/nvim-lspconfig",
    dependencies = {
        -- Mason handles installing the C++ Language Server (clangd)
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",

        -- Autocomplete engine
        "hrsh7th/nvim-cmp",

        -- Completion sources
        "hrsh7th/cmp-nvim-lsp", -- LSP source
        "hrsh7th/cmp-buffer",   -- Text within current buffer
        "hrsh7th/cmp-path",     -- File system paths
        "hrsh7th/cmp-cmdline",  -- Command line autocompletion

        -- Snippet engine (required for nvim-cmp)
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets", -- Useful snippets library
    },
    config = function()
        local cmp = require("cmp")
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- 1. Setup Mason (The installer)
        require("mason").setup()
        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "clangd", -- C++ Language Server
                "rust_analyzer",
                -- Add others here: "pyright", "ts_ls", etc.
            },
            handlers = {
                -- Default handler for installed servers
                function(server_name)
                    require("lspconfig")[server_name].setup({
                        capabilities = capabilities,
                    })
                end,

                -- Specific handler for Lua to fix global 'vim' warning
                ["lua_ls"] = function()
                    require("lspconfig").lua_ls.setup({
                        capabilities = capabilities,
                        settings = {
                            Lua = {
                                diagnostics = { globals = { "vim" } },
                            },
                        },
                    })
                end,
            },
        })

        -- 2. Setup nvim-cmp (The Autocomplete Menu)
        require("luasnip.loaders.from_vscode").lazy_load()

        cmp.setup({
            snippet = {
                expand = function(args)
                    require("luasnip").lsp_expand(args.body)
                end,
            },
            window = {
                completion = cmp.config.window.bordered(),
                documentation = cmp.config.window.bordered(),
            },
            mapping = cmp.mapping.preset.insert({
                ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                ["<C-f>"] = cmp.mapping.scroll_docs(4),
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<C-e>"] = cmp.mapping.abort(),
                ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter to confirm
                ["<Tab>"] = cmp.mapping.select_next_item(),        -- Tab to go down
                ["<S-Tab>"] = cmp.mapping.select_prev_item(),      -- Shift+Tab to go up
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" }, -- Prioritize LSP
                { name = "luasnip" },  -- Snippets
            }, {
                { name = "buffer" },   -- Text in file
            }),
        })
    end,
}
