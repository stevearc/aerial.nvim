(function_declaration
  name: (identifier) @name
  (#set! "kind" "Function")) @symbol

(type_declaration
  (type_spec
    name: (type_identifier) @name
    type: (struct_type) @symbol)
  (#set! "kind" "Struct")) @start

(type_declaration
  (type_spec
    name: (type_identifier) @name
    type: (interface_type) @symbol)
  (#set! "kind" "Interface")) @start

(method_declaration
  receiver: (_) @receiver
  name: (field_identifier) @name
  (#set! "kind" "Method")) @symbol

; Grouped declarations may wrap their specs in a var_spec_list.
(source_file
  (var_declaration
    [
      (var_spec
        (identifier) @name @symbol)
      (_
        (var_spec
          (identifier) @name @symbol))
    ])
  (#not-eq? @name "_")
  (#set! "kind" "Variable"))

(source_file
  (const_declaration
    (const_spec
      (identifier) @name @symbol))
  (#not-eq? @name "_")
  (#set! "kind" "Constant"))

(type_spec
  type: (struct_type
    (field_declaration_list
      (field_declaration
        name: (field_identifier) @name @symbol)))
  (#not-eq? @name "_")
  (#set! "kind" "Field"))
