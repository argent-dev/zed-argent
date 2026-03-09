; Indent after opening braces/brackets/parens
[
  (function_declaration)
  (struct_declaration)
  (enum_declaration)
  (trait_declaration)
  (impl_block)
  (if_expression)
  (while_statement)
  (for_in_statement)
  (loop_statement)
  (match_expression)
  (select_expression)
  (block)
  (closure)
] @indent

; Dedent on closing tokens
["}" "]" ")"] @outdent
