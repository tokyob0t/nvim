;; extends


("lambda" @keyword.function (#set! conceal "λ"))


((call function: (attribute) @method)
 (#eq? @method "math\.sqrt")
 (#set! conceal "/"))

((call function: (identifier) @function.builtin)
 (#eq? @function.builtin "len")
 (#set! conceal "#"))
