(import-macros {: plugin+} :macros)

(local icons (require :icons))
; (local servers (require :servers))

(local servers [])

(plugin+ williamboman/mason-lspconfig.nvim
 {:event :LspAttach
  :cmd [:Mason :MasonInstall :MasonUninstall :MasonUpdate :MasonLog :MasonInstallAll]
  :opts {:automatic_enable false :ensure_installed (vim.tbl_keys servers)}
  :dependencies [(plugin+ Senal-D-A-Gunaratna/swapson.nvim
                  {:opts {:npm {:enabled true :tool "bun"} :pip {:enabled true :tool "uv"}}})
                 (plugin+ mason-org/mason.nvim
                  {:opts {:max_concurrent_installers 5
                          :ui {:border :solid
                               :path :skip
                               :check_outdated_packages_on_open true
                               :icons {:package_installed icons.package.installed
                                       :package_pending icons.package.pending
                                       :package_uninstalled icons.package.uninstalled}}}})]})
