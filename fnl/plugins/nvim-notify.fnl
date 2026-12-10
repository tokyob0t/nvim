(import-macros {: command! : plugin+} :macros)

(plugin+ rcarriga/nvim-notify
 {:event [:VeryLazy :CmdlineEnter]
  :init #(let [notify (require :notify)]
          (command! NotifyTest `(notify "prueba" "info" {:title "nvim-notify" :timeout 4000})
           {:desc "Show a test notification"}))
  :opts {:render :wrapped-compact}})
