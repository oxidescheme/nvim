;; extends

; Keep qualified calls above the generic member capture and below semantic tokens.
([
  (call_expression
    function: (field_expression
      field: (identifier) @function.method.call))
  (generic_function
    function: (field_expression
      field: (identifier) @function.method.call))
]
  (#set! priority 105))
