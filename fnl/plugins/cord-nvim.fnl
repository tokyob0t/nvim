(import-macros {: plugin+} :macros)

(plugin+ vyfor/cord.nvim
 {:event :VeryLazy
  :opts {:advanced {:discord {:reconnect {:enabled true}}}
         :text {:editing (fn [{: cursor_char : cursor_line : filename}]
                          (.. :Editing " " filename "-" cursor_line ":" cursor_char))}}})
