(import-macros {: command! : let! : plugin+} :macros)

(plugin+ folke/which-key.nvim
 {:event "VeryLazy"
  :cmd [:WhichKey]
  :keys [[:<leader>? :<cmd>WhichKey<CR>]]
  :init #(let [which-key (require "which-key")]
          (command! WhichKeyBuffer `(which-key.show {:global false}) {:desc "Show the startup time breakdown"}))
  :opts {:preset "modern"
         :win {:border :solid :height {:min 0 :max 10}}
         :layout {:spacing 3}
         :keys {:scroll_up "<Up>" :scroll_down "<Down>"}}})
