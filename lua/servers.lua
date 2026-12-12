---@type table<string, vim.lsp.Config>
return {
    clangd = {}, -- C/C++
    ruff = {}, -- Python
    -- pylsp = {},
    jedi_language_server = {},

    clojure_lsp = {},
    jsonls = {}, -- JSON
    ts_ls = {}, -- TypeScript/JavaScript
    svelte = {},
    astro = {
        init_options = {
            typescript = {
                -- tsdk = vim.fn.getcwd() .. '/node_modules/typescript/lib',
            },
        },
    },
    biome = {},
    emmet_language_server = {
        init_options = { showSuggestionsAsSnippets = true },
    },
    -- somesass_ls = {},         -- CSS/SCSS
    cssls = {},
    bashls = {}, -- Bash
    -- lua_ls = {},              -- Lua
    emmylua_ls = {},
    fennel_ls = {},
    teal_ls = {}, -- Teal
    -- swiftlint = {},
    -- sourcekit = {},
    qmlls = {
        on_init = function(client)
            vim.lsp.semantic_tokens.enable(false, {
                client_id = client.id,
            })
        end,
    },
    -- bacon_ls = {},
    rust_analyzer = { -- Rust
        settings = {
            ['rust-analyzer'] = {
                diagnostics = { experimental = { enable = true } },
            },
        },
    },
    -- perlpls = {}, -- Perl
    marksman = {}, -- Markdown
    -- vala_ls = {}, -- Vala
    -- nil_ls = {}, -- Nix
    lemminx = {}, -- XML
    mesonlsp = {}, -- Meson
    jdtls = {}, -- Java
    -- groovyls = {},
    -- blueprint_ls = {}, -- Blueprint
    taplo = {}, -- TOML
    -- pasls = {},
    sqls = {}, -- SQL
    postgres_lsp = {},
    -- r_language_server = {},
    gopls = { -- Go
        settings = {
            gopls = {
                semanticTokens = true,
                usePlaceholders = true,
            },
        },
    },
}
