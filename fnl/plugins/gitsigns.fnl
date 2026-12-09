(import-macros {: plugin+} :macros)

(local icons (require :icons))

(plugin+ lewis6991/gitsigns.nvim
 {:event [:BufReadPre :BufNewFile]
  :opts {:signs (collect [key value (pairs icons.gutter)]
                 (values key {:text value}))
         :signs_staged_enable false
         :linehl false
         :current_line_blame true
         :current_line_blame_opts {:delay 0 :virt_text true :use_focus false}}})
