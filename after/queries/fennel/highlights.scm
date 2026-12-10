;; extends

;; _VARARG
((symbol) @constant.builtin
  (#eq? @constant.builtin "_VARARG")
  (#set! priority 150))

;; Lambdas
((symbol) @keyword.function
  (#any-of? @keyword.function "lambda" "λ")
  (#set! conceal "λ"))

;; Functions
; ((symbol) @keyword.function
;   (#eq? @keyword.function "fn")
;   (#set! conceal "󰊕"))

;; Hash Functions
((symbol) @keyword.function
  (#any-of? @keyword.function "hashfn" "#")
  (#set! conceal "#"))
