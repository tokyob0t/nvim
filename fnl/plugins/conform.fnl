(import-macros {: command! : let! : plugin+} :macros)

(plugin+ :stevearc/conform.nvim
 {:cmd :ConformInfo
  :event :BufWritePre
  :init (fn []
         (command! ToggleFormat `(let! [b] disable-autoformat (not vim.b.disable-autoformat))
          {:desc "Toggle autoformat-on-save for the current buffer"}))
  :opts {:format_after_save (fn [bufnr]
                             (when (not (. vim.b bufnr :disable-autoformat))
                              {:lsp_format :fallback :timeout_ms 1000 :async true}))
         :formatters {:kdlfmt {:append_args [:--kdl-version :v1]} :fennelfmt {:command :fennelfmt :args [:-]}}
         :formatters_by_ft {:c [:clang-format]
                            :c++ [:clang-format]
                            :css [:prettier]
                            :rust [:rustfmt]
                            :fennel [:fennelfmt]
                            :clojure [:cljfmt]
                            :go [:gofumpt :golines :goimports :goimports-reviser :gomodifytags]
                            :html [:prettier]
                            :javascript [:biome]
                            :astro [:biome]
                            :json [:biome]
                            :swift [:swiftformat]
                            :kdl [:kdlfmt]
                            :lua [:stylua]
                            :nix [:nixpkgs-fmt :nixfmt]
                            :python [:isort :autoflake :yapf]
                            :sass [:prettier]
                            :scss [:prettier]
                            :sh [:beautysh]
                            :sql [:sqlfmt :sleek]
                            :toml [:taplo]
                            :tsx [:biome]
                            :typescript [:biome]
                            :xml [:xmlformatter]}}})
