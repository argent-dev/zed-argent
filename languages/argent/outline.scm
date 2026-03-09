; Functions
(function_declaration
  name: (identifier) @name) @item

; Structs
(struct_declaration
  name: (identifier) @name) @item

; Enums
(enum_declaration
  name: (identifier) @name) @item

; Traits
(trait_declaration
  name: (identifier) @name) @item

; Impl blocks
(impl_block
  trait_or_type: (identifier) @name) @item

; Methods
(impl_method
  name: (identifier) @name) @item

; Constants
(const_declaration
  name: (identifier) @name) @item

; Type aliases
(type_alias
  name: (identifier) @name) @item
