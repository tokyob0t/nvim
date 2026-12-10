(import-macros {: autocmd! : plugin+} :macros)

(plugin+ nvim-treesitter/nvim-treesitter
 {:event [:BufReadPre :BufNewFile]
  :cmd [:TSInstall :TSInstallFromGrammar :TSUpdate :TSUninstall :TSLog]
  :build ":TSUpdate"
  :init (fn []
         (autocmd! FileType * `(local (_ _) (pcall vim.treesitter.start))))
  :config #(let [ts (require :nvim-treesitter)
                 parsers (require :parsers)]
            (ts.install parsers))})
